import 'package:equatable/equatable.dart';
import 'package:openfoodfacts/openfoodfacts.dart';

abstract class ScannerEvent extends Equatable {
  const ScannerEvent();

  @override
  List<Object?> get props => [];
}

class ScanBarcodeEvent extends ScannerEvent {
  final String barcode;
  const ScanBarcodeEvent(this.barcode);

  @override
  List<Object?> get props => [barcode];
}

class ResetScannerEvent extends ScannerEvent {}

abstract class ScannerState extends Equatable {
  const ScannerState();

  @override
  List<Object?> get props => [];
}

class ScannerInitial extends ScannerState {}

class ScannerLoading extends ScannerState {}

class ScannerLoaded extends ScannerState {
  final Product product;
  const ScannerLoaded(this.product);

  @override
  List<Object?> get props => [product];
}

class ScannerError extends ScannerState {
  final String message;
  const ScannerError(this.message);

  @override
  List<Object?> get props => [message];
}
