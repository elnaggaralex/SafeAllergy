import 'package:equatable/equatable.dart';

abstract class SavedEvent extends Equatable {
  const SavedEvent();
  @override
  List<Object?> get props => [];
}

class LoadSavedItemsEvent extends SavedEvent {}

class UnsaveStoreEvent extends SavedEvent {
  final String title;
  const UnsaveStoreEvent(this.title);

  @override
  List<Object?> get props => [title];
}

class UnsaveProductEvent extends SavedEvent {
  final String barcode;
  const UnsaveProductEvent(this.barcode);

  @override
  List<Object?> get props => [barcode];
}
