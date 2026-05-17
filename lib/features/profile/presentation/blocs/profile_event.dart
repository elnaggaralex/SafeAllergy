import 'package:equatable/equatable.dart';
import '../../domain/entities/user_entity.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();
  @override
  List<Object?> get props => [];
}

class WatchProfileEvent extends ProfileEvent {}

class ProfileUpdatedEvent extends ProfileEvent {
  final UserEntity? user;
  const ProfileUpdatedEvent(this.user);

  @override
  List<Object?> get props => [user];
}

class UploadImageEvent extends ProfileEvent {
  final String base64Image;
  const UploadImageEvent(this.base64Image);

  @override
  List<Object?> get props => [base64Image];
}

class LogoutEvent extends ProfileEvent {}

class DeleteAccountEvent extends ProfileEvent {}
