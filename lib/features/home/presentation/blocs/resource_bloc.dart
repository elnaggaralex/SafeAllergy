import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/resource_entity.dart';
import '../../domain/usecases/get_resources.dart';

// Events
abstract class ResourceEvent extends Equatable {
  const ResourceEvent();

  @override
  List<Object> get props => [];
}

class LoadResourcesEvent extends ResourceEvent {}

// States
abstract class ResourceState extends Equatable {
  const ResourceState();

  @override
  List<Object> get props => [];
}

class ResourceInitial extends ResourceState {}

class ResourceLoading extends ResourceState {}

class ResourceLoaded extends ResourceState {
  final List<ResourceEntity> resources;

  const ResourceLoaded(this.resources);

  @override
  List<Object> get props => [resources];
}

class ResourceError extends ResourceState {
  final String message;

  const ResourceError(this.message);

  @override
  List<Object> get props => [message];
}

// BLoC
class ResourceBloc extends Bloc<ResourceEvent, ResourceState> {
  final GetResources getResources;

  ResourceBloc({required this.getResources}) : super(ResourceInitial()) {
    on<LoadResourcesEvent>((event, emit) async {
      emit(ResourceLoading());
      try {
        await emit.forEach<List<ResourceEntity>>(
          getResources.execute(),
          onData: (resources) => ResourceLoaded(resources),
          onError: (error, stackTrace) => ResourceError(error.toString()),
        );
      } catch (e) {
        emit(ResourceError(e.toString()));
      }
    });
  }
}
