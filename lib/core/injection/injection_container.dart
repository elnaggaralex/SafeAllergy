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
import 'package:safe_allergy/features/allergy/presentation/blocs/allergy_bloc.dart';
import 'package:safe_allergy/features/saved/presentation/blocs/saved_bloc.dart';
import 'package:safe_allergy/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:safe_allergy/features/profile/domain/repositories/profile_repository.dart';
import 'package:safe_allergy/features/profile/domain/usecases/get_profile_stream.dart';
import 'package:safe_allergy/features/profile/domain/usecases/update_profile_image.dart';
import 'package:safe_allergy/features/profile/domain/usecases/logout.dart' as profile_logout;
import 'package:safe_allergy/features/profile/domain/usecases/delete_account.dart';
import 'package:safe_allergy/features/profile/presentation/blocs/profile_bloc.dart';
import 'package:safe_allergy/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:safe_allergy/features/auth/domain/repositories/auth_repository.dart';
import 'package:safe_allergy/features/auth/domain/usecases/login_with_email.dart';
import 'package:safe_allergy/features/auth/domain/usecases/signup_with_email.dart';
import 'package:safe_allergy/features/auth/presentation/blocs/auth_bloc.dart';
import 'package:safe_allergy/features/saved/domain/usecases/get_saved_stores.dart';
import 'package:safe_allergy/features/saved/domain/usecases/get_saved_products.dart';
import 'package:safe_allergy/features/saved/domain/usecases/unsave_store.dart';
import 'package:safe_allergy/features/saved/domain/usecases/unsave_product.dart';
import 'package:safe_allergy/features/saved/domain/repositories/saved_repository.dart';
import 'package:safe_allergy/features/saved/data/repositories/saved_repository_impl.dart';
import 'package:safe_allergy/features/allergy/domain/repositories/allergy_repository.dart';
import 'package:safe_allergy/features/allergy/data/repositories/allergy_repository_impl.dart';
import 'package:safe_allergy/features/home/data/datasources/pollen_remote_data_source.dart';
import 'package:safe_allergy/features/home/data/repositories/pollen_repository_impl.dart';
import 'package:safe_allergy/features/home/domain/repositories/pollen_repository.dart';
import 'package:safe_allergy/features/home/domain/usecases/get_pollen_forecast.dart';
import 'package:safe_allergy/features/home/presentation/blocs/pollen_bloc.dart';
import 'package:safe_allergy/core/services/location_service.dart';
import 'package:safe_allergy/core/presentation/blocs/location_cubit.dart';
import 'package:firebase_auth/firebase_auth.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Core Services
  sl.registerLazySingleton<LocationService>(() => LocationServiceImpl());

  // Features - Home
  // Bloc
  sl.registerLazySingleton(() => LocationCubit(locationService: sl()));
  sl.registerFactory(() => PollenBloc(getPollenForecast: sl()));
  sl.registerFactory(() => ResourceBloc(getResources: sl()));
  sl.registerFactory(() => StoreBloc(getStores: sl()));
  sl.registerFactory(() => ProductBloc(getProducts: sl()));
  sl.registerFactory(() => ScannerBloc(getProductDetails: sl()));
  sl.registerFactory(() => AllergyBloc(repository: sl()));
  sl.registerFactory(() => SavedBloc(
        getSavedStores: sl(),
        getSavedProducts: sl(),
        unsaveStore: sl(),
        unsaveProduct: sl(),
      ));
  sl.registerFactory(() => ProfileBloc(
        getProfileStream: sl(),
        updateProfileImage: sl(),
        logout: sl(),
        deleteAccount: sl(),
      ));
  sl.registerFactory(() => AuthBloc(
        loginWithEmail: sl(),
        signupWithEmail: sl(),
      ));

  // Use cases
  sl.registerLazySingleton(() => GetPollenForecast(sl()));
  sl.registerLazySingleton(() => GetResources(sl()));
  sl.registerLazySingleton(() => GetStores(sl()));
  sl.registerLazySingleton(() => GetProducts(sl()));
  sl.registerLazySingleton(() => GetProductDetails(sl()));
  sl.registerLazySingleton(() => GetSavedStores(sl()));
  sl.registerLazySingleton(() => GetSavedProducts(sl()));
  sl.registerLazySingleton(() => UnsaveStore(sl()));
  sl.registerLazySingleton(() => UnsaveProduct(sl()));
  sl.registerLazySingleton(() => GetProfileStream(sl()));
  sl.registerLazySingleton(() => UpdateProfileImage(sl()));
  sl.registerLazySingleton(() => profile_logout.Logout(sl()));
  sl.registerLazySingleton(() => DeleteAccount(sl()));
  sl.registerLazySingleton(() => LoginWithEmail(sl()));
  sl.registerLazySingleton(() => SignupWithEmail(sl()));

  // Repository
  sl.registerLazySingleton<PollenRepository>(
    () => PollenRepositoryImpl(remoteDataSource: sl()),
  );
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
  sl.registerLazySingleton<SavedRepository>(
    () => SavedRepositoryImpl(),
  );
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(auth: sl(), firestore: sl()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(auth: sl()),
  );

  // Data sources
  sl.registerLazySingleton<PollenRemoteDataSource>(
    () => PollenRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<ScannerRemoteDataSource>(
    () => ScannerRemoteDataSourceImpl(),
  );

  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => FirebaseFirestore.instance);
  sl.registerLazySingleton(() => FirebaseAuth.instance);

  // Core
  sl.registerLazySingleton<PreferencesLocalDataSource>(
    () => PreferencesLocalDataSourceImpl(sharedPreferences: sl()),
  );
}
