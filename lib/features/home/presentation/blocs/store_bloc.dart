import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/store_entity.dart';
import '../../domain/usecases/get_stores.dart';

// Events
abstract class StoreEvent extends Equatable {
  const StoreEvent();

  @override
  List<Object> get props => [];
}

class LoadStoresEvent extends StoreEvent {}

// States
abstract class StoreState extends Equatable {
  const StoreState();

  @override
  List<Object> get props => [];
}

class StoreInitial extends StoreState {}

class StoreLoading extends StoreState {}

class StoreLoaded extends StoreState {
  final List<StoreEntity> stores;

  const StoreLoaded(this.stores);

  @override
  List<Object> get props => [stores];
}

class StoreError extends StoreState {
  final String message;

  const StoreError(this.message);

  @override
  List<Object> get props => [message];
}

// BLoC
class StoreBloc extends Bloc<StoreEvent, StoreState> {
  final GetStores getStores;

  StoreBloc({required this.getStores}) : super(StoreInitial()) {
    on<LoadStoresEvent>((event, emit) async {
      emit(StoreLoading());
      try {
        await emit.forEach<List<StoreEntity>>(
          getStores.execute(),
          onData: (stores) => StoreLoaded(stores),
          onError: (error, stackTrace) => StoreError(error.toString()),
        );
      } catch (e) {
        emit(StoreError(e.toString()));
      }
    });
  }
}
