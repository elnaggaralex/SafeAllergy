import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:safe_allergy/core/data/datasources/preferences_local_data_source.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:safe_allergy/features/home/data/repositories/resource_repository_impl.dart';
import 'package:safe_allergy/features/home/domain/repositories/resource_repository.dart';
import 'package:safe_allergy/features/home/domain/usecases/get_resources.dart';
import 'package:safe_allergy/features/home/presentation/blocs/resource_bloc.dart';
import 'package:safe_allergy/features/store/data/repositories/store_repository_impl.dart';
import 'package:safe_allergy/features/store/domain/repositories/store_repository.dart';
import 'package:safe_allergy/features/store/domain/usecases/get_stores.dart';
import 'package:safe_allergy/features/store/presentation/blocs/store_bloc.dart';
import 'package:safe_allergy/features/product/data/repositories/product_repository_impl.dart';
import 'package:safe_allergy/features/product/domain/repositories/product_repository.dart';
import 'package:safe_allergy/features/product/domain/usecases/get_products.dart';
import 'package:safe_allergy/features/product/presentation/blocs/product_bloc.dart';
import 'package:safe_allergy/features/scanner/data/datasources/scanner_remote_data_source.dart';
import 'package:safe_allergy/features/scanner/data/repositories/scanner_repository_impl.dart';
import 'package:safe_allergy/features/scanner/domain/repositories/scanner_repository.dart';
import 'package:safe_allergy/features/scanner/domain/usecases/get_product_details.dart';
import 'package:safe_allergy/features/scanner/presentation/blocs/scanner_bloc.dart';
import 'package:safe_allergy/features/allergy/data/repositories/allergy_repository_impl.dart';
import 'package:safe_allergy/features/allergy/domain/repositories/allergy_repository.dart';
import 'package:safe_allergy/features/allergy/presentation/blocs/allergy_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Features - Home
  // Bloc
  sl.registerFactory(() => ResourceBloc(getResources: sl()));
  sl.registerFactory(() => StoreBloc(getStores: sl()));
  sl.registerFactory(() => ProductBloc(getProducts: sl()));
  sl.registerFactory(() => ScannerBloc(getProductDetails: sl()));
  sl.registerFactory(() => AllergyBloc(repository: sl()));

  // Use cases
  sl.registerLazySingleton(() => GetResources(sl()));
  sl.registerLazySingleton(() => GetStores(sl()));
  sl.registerLazySingleton(() => GetProducts(sl()));
  sl.registerLazySingleton(() => GetProductDetails(sl()));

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
  sl.registerLazySingleton<ScannerRepository>(
    () => ScannerRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<AllergyRepository>(
    () => AllergyRepositoryImpl(localDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<ScannerRemoteDataSource>(
    () => ScannerRemoteDataSourceImpl(),
  );

  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => FirebaseFirestore.instance);

  // Core
  sl.registerLazySingleton<PreferencesLocalDataSource>(
    () => PreferencesLocalDataSourceImpl(sharedPreferences: sl()),
  );
}
