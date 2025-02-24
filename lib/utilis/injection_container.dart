
import 'package:get_it/get_it.dart';
final sl = GetIt.instance;

Future<void> init() async {
//! blocs/cubits

  // sl.registerFactory(() => LoginCubit(take5Repository: sl()));
  // sl.registerFactory(() => HomeCubit(take5Repository: sl()));
  // sl.registerFactory(() => TripCubit(take5Repository: sl()));
  // sl.registerFactory(() => StepOneCubit(take5Repository: sl()));
  // sl.registerFactory(() => StepTwoCubit(take5Repository: sl()));
  // sl.registerFactory(() => Take5TogetherCubit(take5Repository: sl()));
  // sl.registerFactory(() => EndTripCubit(take5Repository: sl()));

//! Repositories
//   sl.registerLazySingleton<Take5Repository>(() => Take5RepositoryImpl(
//     remoteDataSource: sl(),
//     localDataSource: sl(),
//     deviceConnectivity: sl(),
//   ));

//! Datasources
//   sl.registerLazySingleton<RemoteDataSource>(
//           () => RemoteDataSourceImpl(client: sl()));

  // sl.registerLazySingleton<RemoteDataSource>(
  //     () => RemoteDataSourceImpl(client: sl()));

  //sl.registerLazySingleton<LocalDataSource>(() => LocalDataSourceImpl());

//! Core
//   sl.registerLazySingleton(() => DioClient(sl()));
//   sl.registerLazySingleton(() => LocalStorageService(sl()));
//   sl.registerLazySingleton<NetworkAvailability>(
//           () => NetworkAvailabilityImpl(sl()));
//   sl.registerLazySingleton<DeviceConnectivity>(
//           () => DeviceConnectivityImpl(sl()));
//   sl.registerLazySingleton(() => AttachmentsService(sl()));
//   sl.registerFactory(() => SignalRHelper('http://localhost:5000/chatHub'));

//! External
//   final sharedPreferences = await SharedPreferences.getInstance();
//   sl.registerLazySingleton(() => sharedPreferences);
//   sl.registerLazySingleton(() => Dio(BaseOptions(
//     receiveDataWhenStatusError: true,
//     connectTimeout: 60 * 1000,
//     receiveTimeout: 60 * 1000,
//   )));
//   sl.registerLazySingleton(() => InternetConnectionChecker());
//   sl.registerLazySingleton(() => Connectivity());
//   sl.registerLazySingleton(() => ImagePicker());
}
