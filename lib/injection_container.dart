import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:data_connection_checker_tv/data_connection_checker.dart';

// Core Imports
import 'core/connection/network_info.dart';
import 'core/database/api/dio_consumer.dart';
import 'core/database/api/api_consumer.dart';

// Auth Imports
import 'features/auth/data/datasources/user_local_data_source.dart';
import 'features/auth/data/datasources/user_remote_data_source.dart';
import 'features/auth/data/repositories/user_repository_impl.dart';
import 'features/auth/domain/repositories/user_repository.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/domain/usecases/register_usecase.dart';
import 'features/auth/presentation/cubit/user_cubit.dart';

// Home Imports
import 'features/home/data/datasources/home_local_data_source.dart';
import 'features/home/data/datasources/home_remote_data_source.dart';
import 'features/home/data/repositories/home_repository_impl.dart';
import 'features/home/domain/repositories/home_repository.dart';
import 'features/home/domain/usecases/get_amenities_usecase.dart';
import 'features/home/domain/usecases/get_banners_usecase.dart';
import 'features/home/domain/usecases/get_governorates_usecase.dart';
import 'features/home/presentation/cubit/home_cubit.dart';

// Apartments Imports
import 'features/apartments/data/datasources/apartments_remote_data_source.dart';
import 'features/apartments/data/repositories/apartments_repository_impl.dart';
import 'features/apartments/domain/repositories/apartments_repository.dart';
import 'features/apartments/domain/usecases/create_apartment_usecase.dart';
import 'features/apartments/domain/usecases/delete_apartment_usecase.dart';
import 'features/apartments/domain/usecases/get_apartment_details_usecase.dart';
import 'features/apartments/domain/usecases/get_apartments_usecase.dart';
import 'features/apartments/domain/usecases/get_my_apartments_usecase.dart';
import 'features/apartments/domain/usecases/update_apartment_usecase.dart';
import 'features/apartments/presentation/cubit/apartments_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // ! Features - Auth
  // Cubit
  sl.registerFactory(() => UserCubit(loginUseCase: sl(), registerUseCase: sl()));
  // Use Cases
  sl.registerLazySingleton(() => LoginUseCase(repository: sl()));
  sl.registerLazySingleton(() => RegisterUseCase(repository: sl()));
  // Repository
  sl.registerLazySingleton<UserRepository>(() => UserRepositoryImpl(networkInfo: sl(), remoteDataSource: sl(), localDataSource: sl()));
  // Data Sources
  sl.registerLazySingleton<UserRemoteDataSource>(() => UserRemoteDataSourceImpl(apiConsumer: sl()));
  sl.registerLazySingleton<UserLocalDataSource>(() => UserLocalDataSourceImpl());

  // ! Features - Home (Mocked Data Support)
  // Cubit
  sl.registerFactory(() => HomeCubit(
        getBannersUseCase: sl(),
        getGovernoratesUseCase: sl(),
        getAmenitiesUseCase: sl(),
      ));
  // Use Cases
  sl.registerLazySingleton(() => GetBannersUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetGovernoratesUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetAmenitiesUseCase(repository: sl()));
  // Repository
  sl.registerLazySingleton<HomeRepository>(() => HomeRepositoryImpl(
        remoteDataSource: sl(),
        localDataSource: sl(),
        networkInfo: sl(),
      ));
  // Data Sources
  sl.registerLazySingleton<HomeRemoteDataSource>(() => HomeRemoteDataSourceImpl(apiConsumer: sl()));
  sl.registerLazySingleton<HomeLocalDataSource>(() => HomeLocalDataSourceImpl());

  // ! Features - Apartments
  // Cubit
  sl.registerFactory(() => ApartmentsCubit(
        getApartmentsUseCase: sl(),
        getApartmentDetailsUseCase: sl(),
        getMyApartmentsUseCase: sl(),
        createApartmentUseCase: sl(),
        updateApartmentUseCase: sl(),
        deleteApartmentUseCase: sl(),
      ));
  // Use Cases
  sl.registerLazySingleton(() => GetApartmentsUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetApartmentDetailsUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetMyApartmentsUseCase(repository: sl()));
  sl.registerLazySingleton(() => CreateApartmentUseCase(repository: sl()));
  sl.registerLazySingleton(() => UpdateApartmentUseCase(repository: sl()));
  sl.registerLazySingleton(() => DeleteApartmentUseCase(repository: sl()));
  // Repository
  sl.registerLazySingleton<ApartmentsRepository>(() => ApartmentsRepositoryImpl(
        remoteDataSource: sl(),
        networkInfo: sl(),
      ));
  // Data Sources
  sl.registerLazySingleton<ApartmentsRemoteDataSource>(() => ApartmentsRemoteDataSourceImpl(apiConsumer: sl()));


  // ! Core
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));
  sl.registerLazySingleton<ApiConsumer>(() => DioConsumer(client: sl()));

  // ! External
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => DataConnectionChecker());
}
