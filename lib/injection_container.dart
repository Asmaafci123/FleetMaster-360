import 'package:dio/dio.dart';
import 'package:fms/data/data_sources/local_data_source.dart';
import 'package:fms/logic/maintenance_plant/maintenance_plant_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'core/helper/dio_helper.dart';
import 'data/data_sources/remote_data_source.dart';
import 'data/data_sources/secure_storage.dart';
import 'data/repositories/app_rep.dart';
import 'data/repositories/user_repo.dart';
import 'data/services/device_info_service/device_info_service.dart';
import 'data/services/network/network.dart';
import 'logic/confirm _convert/confirm_convert_trip_cubit.dart';
import 'logic/home/home_cubit.dart';
import 'logic/loading/loading_cubit.dart';
import 'logic/on_road/on_road_cubit.dart';
import 'logic/take5/take5_cubit.dart';
import 'logic/terms_and_conditions/terms_and_conditions_cubit.dart';
import 'logic/truck_faults/truck_faults_cubit.dart';
import 'logic/truck_installations/truck_cubit.dart';
import 'logic/user/user_cubit.dart';
final sl = GetIt.instance;

Future<void> init() async {
  sl.registerFactory(() => UserCubit(userRepository: sl(),deviceInfoService: sl()));
  sl.registerFactory(() => OnRoadCubit(appRepository: sl()));
  sl.registerFactory(() => Take5Cubit(appRepository: sl()));
  sl.registerFactory(() => TruckCubit(appRepository: sl()));
  sl.registerFactory(() => HomeCubit(appRepository: sl()));
  sl.registerFactory(() => TermsAndConditionsCubit(appRepository: sl()));
  sl.registerFactory(() => LoadingCubit(appRepository: sl()));
  sl.registerFactory(() =>TruckFaultsCubit(appRepository: sl()));
  sl.registerFactory(() =>MaintenancePlantCubit(appRepository: sl()));
  sl.registerFactory(() =>ConfirmConvertTripCubit(appRepository: sl()));
  sl.registerLazySingleton<UserRepository>(() => UserRepositoryImpl(
      remoteDataSource: sl(),networkInfo:sl(),secureStorage: sl()));
  sl.registerLazySingleton<AppRepository>(() => AppRepositoryImpl(
      remoteDataSource: sl(),networkInfo:sl(),localDataSource: sl(),secureStorage: sl()));
  sl.registerLazySingleton<RemoteDataSource>(
          () => RemoteDataSourceImpl());
  sl.registerLazySingleton<LocalDataSource>(
          () => LocalDataSourceImpl());
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));
  sl.registerLazySingleton<DeviceInfoService>(() => DeviceInfoService());
  // final sharedPreferences = await SharedPreferences.getInstance();
 // sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton<SecureStorage>(() => SecureStorageImpl());
  sl.registerLazySingleton(() => http.Client());
  sl.registerLazySingletonAsync<Dio>(() async => await DioFactory.getDio());
  sl.registerLazySingleton(() => InternetConnectionChecker.createInstance()
  );
}

