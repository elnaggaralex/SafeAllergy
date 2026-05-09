import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/allergy_repository.dart';
import 'allergy_state.dart';

class AllergyBloc extends Bloc<AllergyEvent, AllergyState> {
  final AllergyRepository repository;

  AllergyBloc({required this.repository}) : super(AllergyInitial()) {
    on<LoadSelectedAllergiesEvent>((event, emit) {
      emit(AllergyLoading());
      final allergies = repository.getSelectedAllergies();
      emit(AllergyLoaded(allergies));
    });

    on<UpdateSelectedAllergiesEvent>((event, emit) async {
      emit(AllergyLoading());
      final result = await repository.setSelectedAllergies(event.allergies);
      result.fold(
        (failure) => emit(AllergyError(failure.message)),
        (_) {
          emit(AllergyUpdated());
          emit(AllergyLoaded(event.allergies));
        },
      );
    });
  }
}
