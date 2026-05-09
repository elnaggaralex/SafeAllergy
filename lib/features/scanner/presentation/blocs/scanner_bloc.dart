import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_product_details.dart';
import 'scanner_state.dart';

class ScannerBloc extends Bloc<ScannerEvent, ScannerState> {
  final GetProductDetails getProductDetails;

  ScannerBloc({required this.getProductDetails}) : super(ScannerInitial()) {
    on<ScanBarcodeEvent>((event, emit) async {
      emit(ScannerLoading());
      final result = await getProductDetails(event.barcode);
      result.fold(
        (failure) => emit(ScannerError(failure.message)),
        (product) => emit(ScannerLoaded(product)),
      );
    });

    on<ResetScannerEvent>((event, emit) {
      emit(ScannerInitial());
    });
  }
}
