import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_profile_stream.dart';
import '../../domain/usecases/update_profile_image.dart';
import '../../domain/usecases/logout.dart';
import '../../domain/usecases/delete_account.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetProfileStream getProfileStream;
  final UpdateProfileImage updateProfileImage;
  final Logout logout;
  final DeleteAccount deleteAccount;

  StreamSubscription? _profileSubscription;

  ProfileBloc({
    required this.getProfileStream,
    required this.updateProfileImage,
    required this.logout,
    required this.deleteAccount,
  }) : super(ProfileInitial()) {
    on<WatchProfileEvent>((event, emit) {
      _profileSubscription?.cancel();
      _profileSubscription = getProfileStream().listen((user) {
        add(ProfileUpdatedEvent(user));
      });
    });

    on<ProfileUpdatedEvent>((event, emit) {
      if (event.user == null) {
        emit(ProfileLoggedOut());
      } else {
        emit(ProfileLoaded(event.user!));
      }
    });

    on<UploadImageEvent>((event, emit) async {
      final currentUserState = state;
      emit(ProfileLoading());
      final result = await updateProfileImage(event.base64Image);
      result.fold(
        (failure) {
          emit(ProfileError(failure.message));
          if (currentUserState is ProfileLoaded) {
            emit(ProfileLoaded(currentUserState.user));
          }
        },
        (_) => {}, // Stream will handle the update
      );
    });

    on<LogoutEvent>((event, emit) async {
      final currentUserState = state;
      emit(ProfileLoading());
      final result = await logout(NoParams());
      result.fold(
        (failure) {
          emit(ProfileError(failure.message));
          if (currentUserState is ProfileLoaded) {
            emit(ProfileLoaded(currentUserState.user));
          }
        },
        (_) => emit(ProfileLoggedOut()),
      );
    });

    on<DeleteAccountEvent>((event, emit) async {
      final currentUserState = state;
      emit(ProfileLoading());
      final result = await deleteAccount(NoParams());
      result.fold(
        (failure) {
          emit(ProfileError(failure.message));
          if (currentUserState is ProfileLoaded) {
            emit(ProfileLoaded(currentUserState.user));
          }
        },
        (_) => emit(ProfileLoggedOut()),
      );
    });
  }

  @override
  Future<void> close() {
    _profileSubscription?.cancel();
    return super.close();
  }
}
