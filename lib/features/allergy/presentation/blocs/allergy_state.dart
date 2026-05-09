import 'package:equatable/equatable.dart';

abstract class AllergyEvent extends Equatable {
  const AllergyEvent();

  @override
  List<Object?> get props => [];
}

class LoadSelectedAllergiesEvent extends AllergyEvent {}

class UpdateSelectedAllergiesEvent extends AllergyEvent {
  final List<String> allergies;
  const UpdateSelectedAllergiesEvent(this.allergies);

  @override
  List<Object?> get props => [allergies];
}

abstract class AllergyState extends Equatable {
  const AllergyState();

  @override
  List<Object?> get props => [];
}

class AllergyInitial extends AllergyState {}

class AllergyLoading extends AllergyState {}

class AllergyLoaded extends AllergyState {
  final List<String> selectedAllergies;
  const AllergyLoaded(this.selectedAllergies);

  @override
  List<Object?> get props => [selectedAllergies];
}

class AllergyUpdated extends AllergyState {}

class AllergyError extends AllergyState {
  final String message;
  const AllergyError(this.message);

  @override
  List<Object?> get props => [message];
}
