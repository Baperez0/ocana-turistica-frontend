import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/network/api_client.dart';
import 'core/network/dio_client.dart';
import 'core/network/network_info.dart';
import 'data/datasources/remote/auth_remote_datasource.dart';
import 'data/datasources/remote/tourist_spot_remote_datasource.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/tourist_spot_repository_impl.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/repositories/tourist_spot_repository.dart';
import 'domain/usecases/auth/login.dart';
import 'domain/usecases/auth/register.dart';
import 'domain/usecases/tourist_spots/get_tourist_spots.dart';
import 'presentation/bloc/auth/auth_bloc.dart';
import 'presentation/bloc/tourist_spot/tourist_spot_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  final dio = Dio();
  sl.registerLazySingleton(() => dio);

  // Core
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());
  sl.registerLazySingleton(() => DioClient(sl()));
  sl.registerLazySingleton(() => ApiClient(sl<DioClient>().dio));

  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
        () => AuthRemoteDataSourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<TouristSpotRemoteDataSource>(
    () => TouristSpotRemoteDataSourceImpl(sl()),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton<TouristSpotRepository>(
    () => TouristSpotRepositoryImpl(sl(), sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => Login(sl()));
  sl.registerLazySingleton(() => Register(sl()));
  sl.registerLazySingleton(() => GetTouristSpots(sl()));

  // Blocs
  sl.registerFactory(
    () => AuthBloc(
      login: sl(),
      register: sl(),
    ),
  );
  sl.registerFactory(
    () => TouristSpotBloc(
      getTouristSpots: sl(),
    ),
  );
}
