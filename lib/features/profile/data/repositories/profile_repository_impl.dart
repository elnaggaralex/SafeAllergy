import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final FirebaseAuth auth;
  final FirebaseFirestore firestore;

  ProfileRepositoryImpl({required this.auth, required this.firestore});

  @override
  Stream<UserEntity?> getProfileStream() {
    final user = auth.currentUser;
    if (user == null) return Stream.value(null);

    return firestore.collection('users').doc(user.uid).snapshots().map((snapshot) {
      final data = snapshot.data();
      return UserEntity(
        uid: user.uid,
        email: user.email,
        displayName: data?['fullName'] ?? user.displayName ?? user.email?.split('@').first,
        photoUrl: data?['photoUrl'] ?? user.photoURL,
        isAnonymous: user.isAnonymous,
      );
    });
  }

  @override
  Future<Either<Failure, void>> updateProfileImage(String base64Image) async {
    try {
      final user = auth.currentUser;
      if (user == null) return Left(ServerFailure('User not logged in'));

      await firestore.collection('users').doc(user.uid).update({
        'photoUrl': base64Image,
      });

      // Try to update Auth photoURL as well
      try {
        await user.updatePhotoURL(base64Image);
      } catch (_) {}

      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await auth.signOut();
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
