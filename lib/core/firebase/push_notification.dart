import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:fms/data/data_sources/secure_storage.dart';
import 'package:fms/logic/home/home_cubit.dart';
import 'package:fms/presentation/screens/home/home_screen.dart';
import 'package:http/http.dart' as http;

import '../../data/data_sources/remote_data_source.dart';
import '../../presentation/screens/notification/notification_screen.dart';
import '../constants/app_constants.dart';
import 'notifcation_service.dart';
class PushNotificationService {
  static init(context) async {
    await getDeviceToken();
    await subscribeToTopicAll();
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) {
      if (message != null) {
        Navigator.pushNamed(context, NotificationScreen.routeName);
      }
    });

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {

      RemoteNotification? notification = message.notification;
      AndroidNotification? android = message.notification?.android;
      if (notification != null && android != null) {
        HomeCubit.get(context).changeNotificationCount(
            AppConstants.userUnSeenNotificationCount! + 1);

        NotificationService notificationService = NotificationService();
        notificationService.initializeNotification();
        notificationService.notifun = () {
          if (ModalRoute.of(context)?.settings.name ==
               TripsScreen.routeName) {
             final completer = Completer();
            final result = Navigator.pushNamedAndRemoveUntil(
                context, NotificationScreen.routeName,
                ModalRoute.withName(TripsScreen.routeName)).whenComplete(() =>
                HomeCubit.get(context).getTrips());
            completer.complete(result);
          } else{
            final completer = Completer();
            final result = Navigator.pushReplacementNamed(
                context, NotificationScreen.routeName,
                result: completer.future);
            completer.complete(result);
          }
        };
        notificationService.displayNotification(
          id: notification.hashCode,
          title: notification.title,
          body: notification.body,
        );
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    //  Navigator.pushNamedAndRemoveUntil(context, NotificationScreen.routeName, ModalRoute.withName(More4uHomeScreen.routeName));
    });

    FirebaseMessaging.instance.onTokenRefresh
        .listen((fcmToken) {
      _sendTokenToServer(fcmToken);
    });
  }

  static getDeviceToken() async {
    String? deviceToken = await FirebaseMessaging.instance.getToken();
    if(deviceToken!=null) {
      _sendTokenToServer(deviceToken);
    }
    print("111111111");
    print(deviceToken);
    print("111111111");
    return deviceToken;
  }

  static subscribeToTopicAll() async {
    await FirebaseMessaging.instance.subscribeToTopic('all');
  }

  static unsubscribeFromTopicAll() async {
    await FirebaseMessaging.instance.unsubscribeFromTopic('all');
  }

  static deleteDeviceToken() async {
    await unsubscribeFromTopicAll();
    await FirebaseMessaging.instance.deleteToken();
  }

  static _sendTokenToServer(String tokenFirebase) async{
    // final secureStorage = SecureStorageImpl();
    // String? userId = await secureStorage.readSecureData('user Number');
    RemoteDataSource remoteDataSource =
    RemoteDataSourceImpl(client: http.Client());
    remoteDataSource
        .updateToken(userNumber:int.parse(AppConstants.userNumber.toString()), token: tokenFirebase,userToken:AppConstants.accessToken,languageCode: AppConstants.languageId??1, truckId: AppConstants.installedTruck?.truckId??"0")
        .then((value) => {});
  }
}
