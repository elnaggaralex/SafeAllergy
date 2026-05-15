import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_saved_stores.dart';
import '../../domain/usecases/get_saved_products.dart';
import '../../domain/usecases/unsave_store.dart';
import '../../domain/usecases/unsave_product.dart';
import 'saved_event.dart';
import 'saved_state.dart';

class SavedBloc extends Bloc<SavedEvent, SavedState> {
  final GetSavedStores getSavedStores;
  final GetSavedProducts getSavedProducts;
  final UnsaveStore unsaveStore;
  final UnsaveProduct unsaveProduct;

  SavedBloc({
    required this.getSavedStores,
    required this.getSavedProducts,
    required this.unsaveStore,
    required this.unsaveProduct,
  }) : super(SavedInitial()) {
    on<LoadSavedItemsEvent>((event, emit) async {
      emit(SavedLoading());
      final storesResult = await getSavedStores(NoParams());
      final productsResult = await getSavedProducts(NoParams());

      storesResult.fold(
        (failure) => emit(SavedError(failure.message)),
        (stores) {
          productsResult.fold(
            (failure) => emit(SavedError(failure.message)),
            (products) => emit(SavedLoaded(stores: stores, products: products)),
          );
        },
      );
    });

    on<UnsaveStoreEvent>((event, emit) async {
      final result = await unsaveStore(event.title);
      result.fold(
        (failure) => emit(SavedError(failure.message)),
        (_) => add(LoadSavedItemsEvent()),
      );
    });

    on<UnsaveProductEvent>((event, emit) async {
      final result = await unsaveProduct(event.barcode);
      result.fold(
        (failure) => emit(SavedError(failure.message)),
        (_) => add(LoadSavedItemsEvent()),
      );
    });
  }
}
