import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:safe_allergy/services/preferences_service.dart';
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
    if (user == null) {
      return Stream.value(const UserEntity(
        uid: '',
        email: null,
        displayName: null,
        photoUrl: null,
        isAnonymous: true,
      ));
    }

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

      await firestore.collection('users').doc(user.uid).set({
        'photoUrl': base64Image,
      }, SetOptions(merge: true));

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

  @override
  Future<Either<Failure, void>> deleteAccount() async {
    try {
      final user = auth.currentUser;
      if (user == null) return Left(ServerFailure('User not logged in'));

      final uid = user.uid;

      // 1. Delete Firestore user document
      await firestore.collection('users').doc(uid).delete();

      // 2. Delete Firebase Auth user
      await user.delete();

      // 3. Clear all local preferences & saved data
      await PreferencesService.clearAll();

      return const Right(null);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        return Left(ServerFailure('requires-recent-login'));
      }
      return Left(ServerFailure(e.message ?? e.toString()));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
