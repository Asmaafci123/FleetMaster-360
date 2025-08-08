import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:fms/data/models/trip_model/trip_model.dart';
import 'package:fms/presentation/helper.dart';
import 'package:fms/presentation/location_helper.dart';
import 'package:fms/presentation/screens/on_Road/bloc/trip-bloc.dart';
import 'package:fms/presentation/screens/splash/splash_screen.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'core/ navigation/route_observer.dart';
import 'core/config/env.dart';
import 'core/config/routes.dart';
import 'core/constants/app_api_end_points.dart';
import 'core/constants/app_constants.dart';
import 'core/constants/app_strings.dart';
import 'core/constants/keys.dart';
import 'core/error/exceptions.dart';
import 'core/helper/app_lifecycle_observer.dart';
import 'core/helper/bloc_observer.dart';
import 'core/helper/dio_helper.dart';
import 'core/thems/app_colors.dart';
import 'core/utils/aes_encryption_helper.dart';
import 'data/data_sources/secure_storage.dart';
import 'data/models/answer_model/answer_model.dart';
import 'data/models/answered_take5_questions/answered_take5_questions.dart';
import 'data/models/location_model/location_model.dart';
import 'data/models/location_qty_data_model/location_qty_data_model.dart';
import 'data/models/onsite_risk_model/onsite_risk_model.dart';
import 'data/models/question_model/question_model.dart';
import 'data/models/received_quantity_model/received_quantity_model.dart';
import 'data/models/risk_model/risk_model.dart';
import 'data/models/stop_model/stop_model.dart';
import 'data/models/sub_trip/sub_trip.dart';
import 'data/models/take5_data_model/take5_data_model.dart';
import 'data/models/truck_model/truck_model.dart';
import 'data/models/un_loading_model/un_loading_model.dart';
import 'injection_container.dart' as di;
import 'logic/confirm _convert/confirm_convert_trip_cubit.dart';
import 'logic/home/home_cubit.dart';
import 'logic/loading/loading_cubit.dart';
import 'logic/maintenance_plant/maintenance_plant_cubit.dart';
import 'logic/on_road/on_road_cubit.dart';
import 'logic/take5/take5_cubit.dart';
import 'logic/truck_faults/truck_faults_cubit.dart';

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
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
  List<String> sleeping = [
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
        final encryptedMessage = utf8.decode(datagram.data);
        final message =
            AesEncryptionHelper.decryptData(encryptedMessage)['message']
                as String;

        Position position = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.high);
        double speed = position.speed * 3.6; // تحويل السرعة من m/s إلى km/h
        print("🚗 Current Speed: ${speed.toStringAsFixed(2)} km/h");
        final responseData = {
          'message': "🚛 السرعة الحالية: ${speed.toStringAsFixed(1)} كم/س"
        };
        final encryptedResponse = AesEncryptionHelper.encryptData(responseData);
        socket.send(
          utf8.encode(encryptedResponse),
          datagram.address,
          datagram.port,
        );
        await flutterTts.setLanguage("ar-EG");
        await flutterTts.setSpeechRate(0.5);
        await flutterTts.setPitch(1.1);
        await flutterTts.setVoice({
          'name': 'ar-sa-x-ase#female_1-local',
          'locale': 'ar-SA',
        });
        if (message == "Sleeping") {
          sleepingCounter++;
          await flutterTts.speak(sleeping[sleepingCounter % 5]);
          await flutterLocalNotificationsPlugin.show(
            889,
            '🔴 سلوك غير طبيعي تم رصده',
            '$message - السرعة الحالية: ${speed.toStringAsFixed(1)} كم/س',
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
        } else if (message == "Texting" || message == "Calling") {
          await flutterTts.speak(
              " من فضلك، انتبه للطريق... الطريق أهم من أي رسالة أو مكالمة! سلامتك. بالدنيا.");
        } else if (message == "Drinking") {
          await flutterTts.speak(
              " عارف إنك عطشان ، بس لحظة واحدة. وإيدك مش على الدركسيون.. ممكن تكلّفك. كتير. من فضلك، انتبه للطريق");
        } else if (message == "Districted") {
          await flutterTts.speak(
              "عينك مش على الطريق! ثواني من الشرود ممكن تكلّف .. كتير، ركّز لو سمحت.");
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

Future<void> handleUnauthorized() async {
  final secureStorage = SecureStorageImpl();

  // Clear tokens
  await secureStorage.deleteSecureData('user accessToken');
  await secureStorage.deleteSecureData('user refreshToken');

  // امسح بيانات المستخدم لو حابب
  await secureStorage.deleteSecureData('user');

  // ممكن تعمل فلاج اسمه isLoggedOutFromBackground
  await secureStorage.writeSecureData('isLoggedOutFromBackground', 'true');

  // توقف الخدمة
  final service = FlutterBackgroundService();
  service.invoke("stopService");

  // ممكن كمان تبعت نوتيفيكيشن توضح للمستخدم
  final flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  flutterLocalNotificationsPlugin.show(
    1010,
    'تم تسجيل الخروج',
    'انتهت صلاحية الجلسة. الرجاء تسجيل الدخول مرة أخرى.',
    const NotificationDetails(
      android: AndroidNotificationDetails(
        'logout_channel',
        'Logout Notification',
        importance: Importance.max,
        priority: Priority.high,
        icon: 'ic_bg_service_small',
      ),
    ),
  );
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
  String? baseUrl;
  HttpOverrides.global = MyHttpOverrides();
  DartPluginRegistrant.ensureInitialized();
  startListeningBroadcast(5005);

  /// OPTIONAL when use custom notification
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  if (service is AndroidServiceInstance) {
    service.setAsForegroundService();
    service.on('setAsForeground').listen((event) {
      service.setAsForegroundService();
    });
    service.on('setAsBackground').listen((event) {
      service.setAsBackgroundService();
    });
    service.on('setBaseUrl').listen((event) {
      baseUrl = event!['baseUrl'];
      print('Base URL received in isolate: $baseUrl');

      // تقدر تستخدمي baseUrl هنا في أي API
    });
  }
  service.on('stopService').listen((event) {
    service.stopSelf();
  });
  final secureStorage = SecureStorageImpl();
  TruckModel? currentTruck;
  final truckJson =
      await secureStorage.readSecureData('installed truck'); // 2. اقرأ البيانات
  if (truckJson != null) {
    final Map<String, dynamic> jsonMap = jsonDecode(truckJson);
    currentTruck = TruckModel.fromJson(jsonMap);
  }

  service.on('startTrip').listen((data) {
    if (data != null) {
      currentTruck = TruckModel.fromJson(data["currentTruck"]);
    }
  });

  Timer.periodic(const Duration(seconds: 60), (timer) async {
    final truckJson = await secureStorage.readSecureData('installed truck');
    if (truckJson != null) {
      final Map<String, dynamic> jsonMap = jsonDecode(truckJson);
      currentTruck = TruckModel.fromJson(jsonMap);
    }
    if (service is AndroidServiceInstance) {
      if (await service.isForegroundService()) {
        if (!await hasLocationPermission()) {
          print('Location permission denied, skipping location update.');
          flutterLocalNotificationsPlugin.show(
            999,
            'صلاحية الموقع معطلة',
            'يرجى تفعيل صلاحية الموقع في الإعدادات حتى يستمر تتبع الشاحنة.',
            const NotificationDetails(
              android: AndroidNotificationDetails(
                'my_foreground',
                'MY FOREGROUND SERVICE',
                icon: 'ic_bg_service_small',
                ongoing: false,
                priority: Priority.high,
                importance: Importance.high,
                playSound: true,
                enableVibration: true,
              ),
            ),
          );
          return;
        }
        double lat = double.maxFinite;
        double long = double.maxFinite;
        String responseMessage = "";
        if (currentTruck != null) {
          bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
          if (!serviceEnabled) {
            flutterLocalNotificationsPlugin.show(
              1000,
              'خدمة الموقع متوقفة',
              'يرجى تفعيل خدمة الموقع (GPS) في جهازك.',
              const NotificationDetails(
                android: AndroidNotificationDetails(
                  'my_foreground',
                  'MY FOREGROUND SERVICE',
                  icon: 'ic_bg_service_small',
                  ongoing: false,
                  priority: Priority.high,
                  importance: Importance.high,
                  playSound: true,
                  enableVibration: true,
                ),
              ),
            );
            return;
          }
          Position p = await Geolocator.getCurrentPosition(
              desiredAccuracy: LocationAccuracy.high);
          lat = p.latitude;
          long = p.longitude;
          http.Client client1 = http.Client();
          try {
            String truckId = currentTruck!.truckId ?? "";
            final secureStorage = SecureStorageImpl();
            AppConstants.accessToken =
                await secureStorage.readSecureData('user accessToken');
            AppConstants.refreshToken =
                await secureStorage.readSecureData('user refreshToken');
            final currentSubTripJson =
                await secureStorage.readSecureData('current sub trip');
            if (currentSubTripJson != null) {
              final Map<String, dynamic> jsonMapSubTrip =
                  jsonDecode(currentSubTripJson);
              AppConstants.currentSubTrip =
                  SubTripModel.fromJson(jsonMapSubTrip);
            }
            if (AppConstants.currentSubTrip != null) {
              LocationModel? nearestDestination;
              double remain = 0;
              List<LocationModel> fromLocations =
                  AppConstants.currentSubTrip?.fromLocations ?? [];
              List<LocationModel> toLocations =
                  AppConstants.currentSubTrip?.toLocations ?? [];
              bool hasRemainingFromLocations =
                  fromLocations.any((loc) => loc.locationStatus ?? false);
              List<LocationModel> activeLocations =
                  hasRemainingFromLocations ? fromLocations : toLocations;
              double? shortestDistance = double.maxFinite;
              Position? currentLocation;
              currentLocation = await Geolocator.getCurrentPosition();
              bool? isConverted = false;
              for (LocationModel destination in activeLocations) {
                double distance = Geolocator.distanceBetween(
                  currentLocation.latitude,
                  currentLocation.longitude,
                  destination.lat!,
                  destination.lng!,
                );
                if (shortestDistance == null || distance < shortestDistance!) {
                  shortestDistance = distance;
                  remain = destination.remainqty ?? 0;
                  nearestDestination = destination;
                }
              }

              if (nearestDestination != null && shortestDistance != null) {
                print(
                    "@@@@@@@@@@@@@@@@@@@@@@@@!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
                print(shortestDistance);
                print(
                    "@@@@@@@@@@@@@@@@@@@@@@@@!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
                if (shortestDistance < 4000 && remain > 0) {
                  print(
                      "@@@@@@@@@@@@@@@@@@@@@@@@!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
                  print(nearestDestination.arrivalFlag);
                  print(
                      "@@@@@@@@@@@@@@@@@@@@@@@@!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
                  final dio = await DioFactory.getDio();
                  final userId =
                      await secureStorage.readSecureData('user Number');
                  print(userId);
                  print(
                      "@@@@@@@@@@@@@@@@@@@@@@@@!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
                  if (nearestDestination.arrivalFlag == false &&
                      userId != null) {
                    print(
                        "@@@@@@@@@@@@@@@@@@@@@@@@!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
                    print('$baseUrl/TripAPI/truckArrivalData');
                    print(
                      {
                        "userNumber": int.parse(userId),
                        "truckId": truckId,
                        "parentTrip": "",
                        "subTrip": AppConstants.currentSubTrip!.tripId,
                        "lat": currentLocation.latitude,
                        "lng": currentLocation.longitude,
                        "locationId": nearestDestination.tripLocationId,
                        "dateTime": DateTime.now().toIso8601String(),
                        "languageId": AppConstants.languageId ?? 2,
                        "isAutomatic": true,
                      },
                    );
                    try {
                      final response = await dio.post(
                        '$baseUrl/TripAPI/truckArrivalData',
                        data: {
                          "userNumber": int.parse(userId),
                          "truckId": truckId,
                          "parentTrip": "",
                          "subTrip": AppConstants.currentSubTrip!.tripId,
                          "lat": currentLocation.latitude,
                          "lng": currentLocation.longitude,
                          "locationId": nearestDestination.tripLocationId,
                          "dateTime": DateTime.now().toIso8601String(),
                          "languageId": AppConstants.languageId ?? 2,
                          "isAutomatic": true,
                        },
                        options: Options(
                          headers: {
                            'Content-Type': 'application/json',
                            'Authorization': 'Bearer ${AppConstants.accessToken}',
                          },
                        ),
                      );
                      if (response.statusCode == 200) {
                        final result = response.data;
                        print(result);
                      } else if (response.statusCode == 401) {
                        final result = response.data;
                        if (result.isNotEmpty && result['message'] != null) {
                          print(result['message']);
                          throw ServerException(result['message']);
                        } else {
                          throw ServerException(
                              AppStrings.someThingWentWrong.tr());
                        }
                      } else {
                        final result = response.data;
                        if (result != null && result['message'] != null) {
                          throw ServerException(result['message']);
                        } else {
                          throw ServerException(
                              AppStrings.someThingWentWrong.tr());
                        }
                      }
                    } on DioException catch (e) {
                      if (e.response?.statusCode == 401) {
                        final result = e.response?.data;
                        if (result.isNotEmpty && result['message'] != null) {
                          await handleUnauthorized();
                          return;
                        } else {
                          throw ServerException(
                              AppStrings.someThingWentWrong.tr());
                        }
                      }

                      final responseData = e.response?.data;
                      if (responseData != null &&
                          responseData['message'] != null) {
                        throw ServerException(responseData['message']);
                      }
                      throw ServerException(AppStrings.someThingWentWrong.tr());
                    }
                  }
                  if (!hasRemainingFromLocations) {
                    var result =
                        await sortLocationsAndGetMinDistance(toLocations);
                    List<LocationModel> sortedList =
                        List.from(result['sortedLocations']);
                    LocationModel updatedLocation =
                        sortedList[0].copyWith(arrivalFlag: true);
                    sortedList[0] = updatedLocation;
                    int index = toLocations.indexWhere((loc) =>
                        loc.tripLocationId == updatedLocation.tripLocationId);
                    List<LocationModel> newList =
                        List.from(toLocations); // نسخة قابلة للتعديل
                    if (index != -1) {
                      newList[index] = updatedLocation;
                    }
                    toLocations = newList;
                    AppConstants.currentSubTrip =
                        AppConstants.currentSubTrip!.copyWith(
                      toLocations: toLocations,
                    );
                    final secureStorage = SecureStorageImpl();
                    secureStorage.writeSecureData('current sub trip',
                        jsonEncode(AppConstants.currentSubTrip!.toJson()));
                    double minDist = result['minDistance'];
                  } else if (hasRemainingFromLocations) {
                    var result =
                        await sortLocationsAndGetMinDistance(fromLocations);
                    List<LocationModel> sortedList =
                        List.from(result['sortedLocations']);
                    LocationModel updatedLocation =
                        sortedList[0].copyWith(arrivalFlag: true);
                    sortedList[0] = updatedLocation;
                    int index = fromLocations.indexWhere((loc) =>
                        loc.tripLocationId == updatedLocation.tripLocationId);
                    List<LocationModel> newList =
                        List.from(toLocations); // نسخة قابلة للتعديل
                    if (index != -1) {
                      newList[index] = updatedLocation;
                    }
                    fromLocations = newList;
                    AppConstants.currentSubTrip =
                        AppConstants.currentSubTrip!.copyWith(
                      fromLocations: fromLocations,
                    );
                    final secureStorage = SecureStorageImpl();
                    secureStorage.writeSecureData('current sub trip',
                        jsonEncode(AppConstants.currentSubTrip!.toJson()));
                  }
                }
              }
            }
            final isForeground =
                await secureStorage.readSecureData('isInForeground');

            final response =
                await client1.post(Uri.parse('$baseUrl/TruckAPI/truckStatus'),
                    headers: {
                      'Content-Type': 'application/json',
                      'Authorization': 'Bearer ${AppConstants.accessToken}',
                    },
                    body: jsonEncode({
                      "truckId": truckId,
                      "lat": lat,
                      "lng": long,
                      "languageId": AppConstants.languageId ?? 2,
                      "dateTime": DateTime.now().toIso8601String(),
                      "parentTrip": "0",
                      "subTrip": "0",
                      "locationId": 0,
                      "isForeground": isForeground
                    }));
            Position position = await Geolocator.getCurrentPosition(
                desiredAccuracy: LocationAccuracy.high);
            double speed = position.speed * 3.6; // تحويل السرعة من m/s إلى km/h
            print("🚗 Current Speed: ${speed.toStringAsFixed(2)} km/h");
            if (response.statusCode == 200) {
              responseMessage = "✅ Location sent successfully";
              flutterLocalNotificationsPlugin.show(
                888,
                ' ${currentTruck?.truckNumber ?? ""} موقع الشاحنة',
                "speed: $speed lat:$lat ,long:$long, $responseMessage",
                const NotificationDetails(
                  android: AndroidNotificationDetails(
                    'my_foreground',
                    'MY FOREGROUND SERVICE',
                    icon: 'ic_bg_service_small',
                    ongoing: true,
                    importance: Importance.max,
                    priority: Priority.high,
                    playSound: false, // أو true لو حابب صوت
                    enableVibration: true,
                  ),
                ),
              );
            } else if (response.statusCode == 401) {
              final dio = await DioFactory.getDio();
              try {
                final response = await dio.post(
                  '$baseUrl/DriverAPI/refreshToken',
                  data: {
                    "accessToken": AppConstants.accessToken,
                    "refreshToken": AppConstants.refreshToken
                  },
                  queryParameters: {"languageId": 2},
                  options: Options(
                    headers: {
                      'Content-Type': 'application/json',
                    },
                  ),
                );
                if (response.statusCode == 200) {
                  final result = response.data;
                  final secureStorage = SecureStorageImpl();
                  await secureStorage.deleteSecureData('user accessToken');
                  await secureStorage.deleteSecureData('user refreshToken');
                  secureStorage.writeSecureData(
                      'user accessToken', result['data']['accessToken']);
                  secureStorage.writeSecureData(
                      'user refreshToken', result['data']['refreshToken']);
                  AppConstants.accessToken =
                      await secureStorage.readSecureData('user accessToken');
                  AppConstants.refreshToken =
                      await secureStorage.readSecureData('user refreshToken');
                } else if (response.statusCode == 401) {
                  final result = response.data;
                  if (result.isNotEmpty && result['message'] != null) {
                    throw ServerException(result['message']);
                  } else {
                    throw ServerException(AppStrings.someThingWentWrong.tr());
                  }
                } else {
                  final result = response.data;
                  if (result != null && result['message'] != null) {
                    throw ServerException(result['message']);
                  } else {
                    throw ServerException(AppStrings.someThingWentWrong.tr());
                  }
                }
              } on DioException catch (e) {
                if (e.response?.statusCode == 401) {
                  final result = e.response?.data;
                  if (result.isNotEmpty && result['message'] != null) {
                    await handleUnauthorized();
                    return;
                  } else {
                    throw ServerException(AppStrings.someThingWentWrong.tr());
                  }
                }

                final responseData = e.response?.data;
                if (responseData != null && responseData['message'] != null) {
                  throw ServerException(responseData['message']);
                }
                throw ServerException(AppStrings.someThingWentWrong.tr());
              }
            }
          } catch (e, stackTrace) {
            responseMessage = "❗ خطأ: $e";
          }
        }
      }
    }
  });
}

Future<void> prepareService() async {
  final service = FlutterBackgroundService();

  const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'my_foreground',
    'MY FOREGROUND SERVICE',
    description: 'This channel is used for important notifications.',
    importance: Importance.low,
  );

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);

  await service.configure(
    androidConfiguration: AndroidConfiguration(
      onStart: onStart,
      autoStart: false, // IMPORTANT: Don't auto-start
      isForegroundMode: true,
      notificationChannelId: 'my_foreground',
      initialNotificationTitle: '🚛 تتبع الموقع غير مفعل',
      initialNotificationContent: 'في انتظار بدء الرحلة',
      foregroundServiceNotificationId: 888,
    ),
    iosConfiguration: IosConfiguration(
      autoStart: false,
      onForeground: onStart,
      onBackground: onIosBackground,
    ),
  );
  final baseUrl = AppConstants.env?['API_URL'] ?? '';
  service.invoke('setBaseUrl', {'baseUrl': baseUrl});
}

Future<void> initializeAppCore() async {
  WidgetsFlutterBinding.ensureInitialized();

  HttpOverrides.global = MyHttpOverrides();
  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = MyHttpOverrides();
  await Hive.initFlutter();
  await Firebase.initializeApp();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  await di.init();
  Bloc.observer = MyBlocObserver();
  WidgetsBinding.instance.addObserver(AppLifecycleObserver());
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
  await prepareService();
  timeago.setLocaleMessages('ar', timeago.ArMessages());
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final secureStorage = SecureStorageImpl();
    if (state == AppLifecycleState.resumed) {
      secureStorage.writeSecureData('isInForeground', 'true');
    } else if (state == AppLifecycleState.paused) {
      secureStorage.writeSecureData('isInForeground', 'false');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeCubit>(
          create: (context) => di.sl<HomeCubit>(),
        ),
        BlocProvider<TripBloc>(
          create: (BuildContext context) => TripBloc(),
        ),
        BlocProvider<OnRoadCubit>(create: (context) => di.sl<OnRoadCubit>()),
        BlocProvider<LoadingCubit>(create: (context) => di.sl<LoadingCubit>()),
        BlocProvider<TruckFaultsCubit>(
            create: (context) => di.sl<TruckFaultsCubit>()),
        BlocProvider<Take5Cubit>(create: (context) => di.sl<Take5Cubit>()),
        BlocProvider<MaintenancePlantCubit>(
            create: (context) => di.sl<MaintenancePlantCubit>()),
        BlocProvider<ConfirmConvertTripCubit>(
            create: (context) => di.sl<ConfirmConvertTripCubit>()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        child: MaterialApp(
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          debugShowCheckedModeBanner: false,
          navigatorKey: navigatorKey,
          title: 'FleetMaster 360',
          navigatorObservers: [routeObserver],
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: AppColors.mainColor),
            useMaterial3: true,
          ),
          onGenerateRoute: AppRoutes.onGenerateRoutes,
          initialRoute: SplashScreen.routeName,
        ),
      ),
    );
  }
}
