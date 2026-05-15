import 'package:equatable/equatable.dart';
import '../../../../services/saved_service.dart';

abstract class SavedState extends Equatable {
  const SavedState();
  @override
  List<Object?> get props => [];
}

class SavedInitial extends SavedState {}

class SavedLoading extends SavedState {}

class SavedLoaded extends SavedState {
  final List<SavedStore> stores;
  final List<SavedProduct> products;

  const SavedLoaded({required this.stores, required this.products});

  @override
  List<Object?> get props => [stores, products];
}

class SavedError extends SavedState {
  final String message;
  const SavedError(this.message);

  @override
  List<Object?> get props => [message];
}
