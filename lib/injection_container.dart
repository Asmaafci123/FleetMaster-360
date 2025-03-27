
import 'package:fms/data/data_sources/local_data_source.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'core/services/network/network.dart';
import 'data/data_sources/remote_data_source.dart';
import 'data/data_sources/secure_storage.dart';
import 'data/repositories/app_rep.dart';
import 'data/repositories/user_repo.dart';
import 'logic/on_road/on_road_cubit.dart';
import 'logic/take5/take5_cubit.dart';
import 'logic/truck_installations/truck_cubit.dart';
import 'logic/user/admin/admin_cubit.dart';
import 'logic/user/driver/user_cubit.dart';
import 'logic/user/terms_and_conditions/terms_and_conditions_cubit.dart';
final sl = GetIt.instance;
Future<void> init() async {
  sl.registerFactory(() => AdminCubit(userRepository: sl()));
  sl.registerFactory(() => UserCubit(userRepository: sl()));
  sl.registerFactory(() => OnRoadCubit(appRepository: sl()));
  sl.registerFactory(() => Take5Cubit(appRepository: sl()));
  sl.registerFactory(() => TruckCubit(appRepository: sl()));
  sl.registerFactory(() => TermsAndConditionsCubit(appRepository: sl()));
  sl.registerLazySingleton<UserRepository>(() => UserRepositoryImpl(
      remoteDataSource: sl(),networkInfo:sl(),secureStorage: sl()));
  sl.registerLazySingleton<AppRepository>(() => AppRepositoryImpl(
      remoteDataSource: sl(),networkInfo:sl(),localDataSource: sl()));
  sl.registerLazySingleton<RemoteDataSource>(
          () => RemoteDataSourceImpl(client: sl()));
  sl.registerLazySingleton<LocalDataSource>(
          () => LocalDataSourceImpl());
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));
  // final sharedPreferences = await SharedPreferences.getInstance();
 // sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton<SecureStorage>(() => SecureStorageImpl());
  sl.registerLazySingleton(() => http.Client());
  sl.registerLazySingleton(() => InternetConnectionChecker.createInstance()
  );
}

