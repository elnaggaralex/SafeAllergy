import 'package:get_it/get_it.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:safe_allergy/features/home/data/repositories/resource_repository_impl.dart';
import 'package:safe_allergy/features/home/data/repositories/store_repository_impl.dart';
import 'package:safe_allergy/features/home/domain/repositories/resource_repository.dart';
import 'package:safe_allergy/features/home/domain/repositories/store_repository.dart';
import 'package:safe_allergy/features/home/domain/usecases/get_resources.dart';
import 'package:safe_allergy/features/home/domain/usecases/get_stores.dart';
import 'package:safe_allergy/features/home/presentation/blocs/resource_bloc.dart';
import 'package:safe_allergy/features/home/presentation/blocs/store_bloc.dart';
import '../../features/home/data/repositories/product_repository_impl.dart';
import '../../features/home/domain/repositories/product_repository.dart';
import '../../features/home/domain/usecases/get_products.dart';
import '../../features/home/presentation/blocs/product_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Features - Home
  // Bloc
  sl.registerFactory(() => ResourceBloc(getResources: sl()));
  sl.registerFactory(() => StoreBloc(getStores: sl()));
  sl.registerFactory(() => ProductBloc(getProducts: sl()));

  // Use cases
  sl.registerLazySingleton(() => GetResources(sl()));
  sl.registerLazySingleton(() => GetStores(sl()));
  sl.registerLazySingleton(() => GetProducts(sl()));

  // Repository
  sl.registerLazySingleton<ResourceRepository>(
    () => ResourceRepositoryImpl(firestore: sl()),
  );
  sl.registerLazySingleton<StoreRepository>(
    () => StoreRepositoryImpl(firestore: sl()),
  );
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(firestore: sl()),
  );

  // External
  sl.registerLazySingleton(() => FirebaseFirestore.instance);
}
