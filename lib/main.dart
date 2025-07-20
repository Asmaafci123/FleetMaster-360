import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:fms/core/config/routes.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/constants/keys.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/data/models/answer_model/answer_model.dart';
import 'package:fms/data/models/location_model/location_model.dart';
import 'package:fms/data/models/received_quantity_model/received_quantity_model.dart';
import 'package:fms/data/models/take5_data_model/take5_data_model.dart';
import 'package:fms/data/models/truck_model/truck_model.dart';
import 'package:fms/data/models/un_loading_model/un_loading_model.dart';
import 'package:fms/logic/maintenance_plant/maintenance_plant_cubit.dart';
import 'package:fms/presentation/screens/on_Road/bloc/trip-bloc.dart';
import 'package:fms/presentation/screens/splash/splash_screen.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/constants/app_api_end_points.dart';
import 'core/constants/app_assets.dart';
import 'core/helper/bloc_observer.dart';
import 'data/data_sources/secure_storage.dart';
import 'data/models/answered_take5_questions/answered_take5_questions.dart';
import 'data/models/location_qty_data_model/location_qty_data_model.dart';
import 'data/models/onsite_risk_model/onsite_risk_model.dart';
import 'data/models/question_model/question_model.dart';
import 'data/models/risk_model/risk_model.dart';
import 'data/models/stop_model/stop_model.dart';
import 'data/services/location/location.dart';
import 'injection_container.dart' as di;
import 'logic/confirm _convert/confirm_convert_trip_cubit.dart';
import 'logic/home/home_cubit.dart';
import 'logic/loading/loading_cubit.dart';
import 'logic/on_road/on_road_cubit.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_background_service_android/flutter_background_service_android.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'logic/take5/take5_cubit.dart';
import 'logic/truck_faults/truck_faults_cubit.dart';
class MyHttpOverrides extends HttpOverrides{
  @override
  HttpClient createHttpClient(SecurityContext? context){
    return super.createHttpClient(context)
      ..badCertificateCallback = (X509Certificate cert, String host, int port)=> true;
  }
}
startListeningBroadcast(int port) async {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();
  final FlutterTts flutterTts = FlutterTts();
  int sleepingCounter = 0;
  final RawDatagramSocket socket = await RawDatagramSocket.bind(
    InternetAddress.anyIPv4,
    port,
    reuseAddress: true,
    reusePort: true, // ضروري لبعض الشبكات
  );
  List<String>sleeping=[
    " شكلك مرهق.. يا بطل! السلامة أهم من الوصول... خذ لك استراحة. بسيطة. وارجع كمل. الطريق. بأمان.",
    "واضح إنك محتاج راحة... خذ لك دقيقة، شد حيلك، وارجع للطريق بتركيز. سلامتك بالدنيا يا بطل.",
    "لو حاسس إنك مرهق، لا تتردد... خذ لك لحظة راحة، لأن الوصول ما يسوى بدون سلامة.",
    "التعب واضح عليك... مافي شيء أهم من راحتك. وقف شوي، ريّح، وكمّل بأمان.",
    "سلامتك أهم من أي مشوار... لحظة راحة الحين، أحسن من ندم بعدين."
  ];
  socket.listen((RawSocketEvent event) async {
    if (event == RawSocketEvent.read) {
      final datagram = socket.receive();
      if (datagram != null) {
        final message = utf8.decode(datagram.data);
        final senderIp = datagram.address.address;
        await flutterTts.setLanguage("ar-EG");
        await flutterTts.setSpeechRate(0.5);
        await flutterTts.setPitch(1.1);
        await flutterTts.setVoice({
          'name': 'ar-sa-x-ase#female_1-local',
          'locale': 'ar-SA',
        });
        if(message=="Sleeping"){
          sleepingCounter++;
         await flutterTts.speak(sleeping[sleepingCounter % 5]);
          await flutterLocalNotificationsPlugin.show(
            889,
            '🔴 سلوك غير طبيعي تم رصده',
            message,
            const NotificationDetails(
              android: AndroidNotificationDetails(
                'my_foreground',
                'MY FOREGROUND SERVICE',
                icon: 'ic_bg_service_small',
                importance: Importance.high,
                priority: Priority.high,
                playSound: true,
              ),
            ),
          );
        }
        else if(message=="Texting" || message=="Calling" )
          {
            await flutterTts.speak(" من فضلك، انتبه للطريق... الطريق أهم من أي رسالة أو مكالمة! سلامتك. بالدنيا.");
          }
        else if(message=="Drinking")
        {
          await flutterTts.speak(" عارف إنك عطشان ، بس لحظة واحدة. وإيدك مش على الدركسيون.. ممكن تكلّفك. كتير. من فضلك، انتبه للطريق");
        }
        else if(message=="Districted")
        {
          await flutterTts.speak("عينك مش على الطريق! ثواني من الشرود ممكن تكلّف .. كتير، ركّز لو سمحت.");
        }
          await flutterLocalNotificationsPlugin.show(
          889,
          '🔴 سلوك غير طبيعي تم رصده',
          message,
          const NotificationDetails(
            android: AndroidNotificationDetails(
              'my_foreground',
              'MY FOREGROUND SERVICE',
              icon: 'ic_bg_service_small',
              importance: Importance.high,
              priority: Priority.high,
              playSound: true,
            ),
          ),
        );
      }
    }
  });
}
Future<void> initializeService() async {
  final service = FlutterBackgroundService();

  /// OPTIONAL, using custom notification channel id
  const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'my_foreground', // id
    'MY FOREGROUND SERVICE', // title
    description:
    'This channel is used for important notifications.', // description
    importance: Importance.low, // importance must be at low or higher level
  );

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
      AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);

  await service.configure(
    androidConfiguration: AndroidConfiguration(
      // this will be executed when app is in foreground or background in separated isolate
      onStart: onStart,
      // auto start service
      autoStart: true,
      isForegroundMode: true,
      notificationChannelId: 'my_foreground',
      initialNotificationTitle: 'AWESOME SERVICE',
      initialNotificationContent: 'Initializing',
      foregroundServiceNotificationId: 888,
    ),
    iosConfiguration: IosConfiguration(
      // auto start service
      autoStart: false,
      // this will be executed when app is in foreground in separated isolate
      onForeground: onStart,
      // you have to enable background fetch capability on xcode project
      onBackground: onIosBackground,
    ),
  );

  await service.startService();
}

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print('Handling a background message ${message.messageId}');
}
@pragma('vm:entry-point')
Future<bool> onIosBackground(ServiceInstance service) async {
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();
  SharedPreferences preferences = await SharedPreferences.getInstance();
  await preferences.reload();
  final log = preferences.getStringList('log') ?? <String>[];
  log.add(DateTime.now().toIso8601String());
  await preferences.setStringList('log', log);
  return true;
}


@pragma('vm:entry-point')
void onStart(ServiceInstance service) async {
  HttpOverrides.global = MyHttpOverrides();
  DartPluginRegistrant.ensureInitialized();
  startListeningBroadcast(5005);

  /// OPTIONAL when use custom notification
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  if (service is AndroidServiceInstance) {
    service.on('setAsForeground').listen((event) {
      service.setAsForegroundService();
    });
    service.on('setAsBackground').listen((event) {
      service.setAsBackgroundService();
    });
  }
  service.on('stopService').listen((event) {
    service.stopSelf();
  });
  final secureStorage = SecureStorageImpl();
  TruckModel? currentTruck;
  final truckJson = await  secureStorage.readSecureData('installed truck');// 2. اقرأ البيانات
  if (truckJson != null) {
    final Map<String, dynamic> jsonMap = jsonDecode(truckJson);
    currentTruck =TruckModel.fromJson(jsonMap);
  }

  service.on('startTrip').listen((data) {
    if(data!=null){
      currentTruck=TruckModel.fromJson(data["currentTruck"]);
    }
  });

  Timer.periodic(const Duration(seconds:10), (timer) async {
    final truckJson = await secureStorage.readSecureData('installed truck');
    if (truckJson != null) {
      final Map<String, dynamic> jsonMap = jsonDecode(truckJson);
      currentTruck = TruckModel.fromJson(jsonMap);
    }
    if (service is AndroidServiceInstance) {
      if (await service.isForegroundService()) {
        double lat = double.maxFinite;
        double long= double.maxFinite;
        String responseMessage="";
        if (currentTruck!=null) {
          var loc = LocationService();
          Position? p = await loc.getCurrentLocation();
          lat=p.latitude;
          long=p.longitude;
          http.Client client1=http.Client();
          try {
            String truckId=currentTruck!.truckId??"";
            final response = await client1.post(Uri.parse(AppEndpoints.sendTruckStatus),
                headers: {
                  'Content-Type': 'application/json',
                  'Authorization': 'Bearer ${AppConstants.accessToken}',
                },
                body: jsonEncode({
                  "truckId": truckId,
                  "lat": lat,
                  "lng":long,
                  "languageId":AppConstants.languageId??2,
                  "dateTime": DateTime.now().toIso8601String(),
                  "parentTrip":"0",
                  "subTrip":"0",
                  "locationId":0,
                }));
            if (response.statusCode == 200) {
              final responseJson = jsonDecode(response.body);
              bool convertFlag = responseJson['data']?['isConverted'] == true;
             // bool convertFlag=true;
              print(responseJson);
              responseMessage = "✅ Location sent successfully";

              if (convertFlag) {
                responseMessage += "\n🚛 تم التحويل بنجاح";

                // إشعار خاص بحالة التحويل
                flutterLocalNotificationsPlugin.show(
                  889,
                  'تحويل الرحلة',
                  '🚛 تم تحويل الرحلة بنجاح!',
                  const NotificationDetails(
                    android: AndroidNotificationDetails(
                      'convert_channel',
                      'رحلات تم تحويلها',
                      importance: Importance.max,
                      priority: Priority.high,
                      icon: 'ic_bg_service_small',
                    ),
                  ),
                );

                // ممكن تخزني حالة التحويل في shared preferences مثلاً
                // SharedPreferences prefs = await SharedPreferences.getInstance();
                // await prefs.setBool("converted", true);
              }

            } else {
              responseMessage = "❌ Failed to send location: ${response.statusCode}";
            }
          } catch (e, stackTrace) {
            responseMessage = "❗ خطأ: $e";
          }
       }
        flutterLocalNotificationsPlugin.show(
          888,
          ' ${currentTruck?.truckNumber??""} موقع الشاحنة',
          " lat:$lat ,long:$long, $responseMessage",
          const NotificationDetails(
            android: AndroidNotificationDetails(
              'my_foreground',
              'MY FOREGROUND SERVICE',
              icon: 'ic_bg_service_small',
              ongoing: true,
            ),
          ),
        );

      }
    }
  });
}
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = MyHttpOverrides();
  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
 // FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;

  await di.init();
  await Hive.initFlutter();
  Bloc.observer = MyBlocObserver();
  Hive.registerAdapter(StopModelAdapter());
  Hive.registerAdapter(QuestionModelAdapter());
  Hive.registerAdapter(OnSiteRiskModelAdapter());
  Hive.registerAdapter(LocationQtyDataModelAdapter());
  Hive.registerAdapter(Take5DataModelAdapter());
  Hive.registerAdapter(AnsweredTake5QuestionsModelAdapter());
  Hive.registerAdapter(Take5OperationModelAdapter());
  Hive.registerAdapter(LocationModelAdapter());
  Hive.registerAdapter(AnswerModelAdapter());
  Hive.registerAdapter(ReceivedQuantityModelAdapter());
  await Hive.openBox<RiskModel>('All Risks');
  await Hive.openBox<StopModel>('stop model');
  await Hive.openBox<Take5DataModel>('take5 master data model');
  await Hive.openBox<DateTime>(take5Step1StartTimeKey);
  await Hive.openBox<AnsweredTake5QuestionsModel>('take5 step1 false ids');
  await Hive.openBox<DateTime>(take5Step2StartTimeKey);
  await Hive.openBox<AnsweredTake5QuestionsModel>('take5 step2 false ids');
  await Hive.openBox(take5OnSiteRisksKey);
  await Hive.openBox<Take5OperationModel>(take5StartOperationKey);
  await Hive.openBox<Take5OperationModel>(take5EndOperationKey);
  await Hive.openBox<LocationModel>(selectedLocationKey);
  await Hive.openBox(take5StepKey);
  await Hive.openBox<LocationModel>(selectedPlantKey);
  await Hive.openBox(fuelScreenKey);
  await Hive.openBox<DateTime>(takeLoadingUnLoadingStartTimeKey);
  var loc = LocationService();
  await loc.checkPermission();
  await initializeService();
  timeago.setLocaleMessages('ar', timeago.ArMessages());
  runApp(
      EasyLocalization(
          path: AppAssets.appTranslations,
          supportedLocales: const [
            Locale('en'),
            Locale('ar'),
          ],
          fallbackLocale: const Locale('en'),
          startLocale: const Locale('ar'),
          child: const MyApp()));
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeCubit>( create: (context) => di.sl<HomeCubit>(),),
        BlocProvider<TripBloc>(
          create: (BuildContext context) => TripBloc(),
        ),
        BlocProvider<OnRoadCubit>(create: (context) => di.sl<OnRoadCubit>()),
        BlocProvider<LoadingCubit>(create: (context) => di.sl<LoadingCubit>()),
        BlocProvider<TruckFaultsCubit>(create: (context) => di.sl<TruckFaultsCubit>()),
        BlocProvider<Take5Cubit>(  create: (context) =>di.sl<Take5Cubit>()),
        BlocProvider<MaintenancePlantCubit>(  create: (context) =>di.sl<MaintenancePlantCubit>()),
        BlocProvider<ConfirmConvertTripCubit>(  create: (context) =>di.sl<ConfirmConvertTripCubit>()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        child: MaterialApp(
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          debugShowCheckedModeBanner: false,
          title: 'FleetMaster 360',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: AppColors.mainColor),
            useMaterial3: true,
          ),
          onGenerateRoute: AppRoutes.onGenerateRoutes,
          initialRoute:SplashScreen.routeName,
        ),
      ),
    );
  }
}
