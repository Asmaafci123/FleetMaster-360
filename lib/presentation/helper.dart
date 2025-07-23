import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:fms/data/repositories/app_rep.dart';
import 'package:fms/presentation/screens/fuel/fuel_screen.dart';
import 'package:fms/presentation/screens/home/home_screen.dart';
import 'package:fms/presentation/screens/maintenance/maintenance_screen.dart';
import 'package:fms/presentation/screens/notification/notification_screen.dart';
import 'package:fms/presentation/screens/on_Road/trip.dart';
import 'package:fms/presentation/screens/plant_maintenance_screen/plant_maintenance_screen.dart';
import 'package:fms/presentation/screens/precheck/precheck_screen.dart';
import 'package:fms/presentation/screens/precheck_tools/precheck_tools_screen.dart';
import 'package:fms/presentation/screens/selected_sub_trip/sub_trip_details_screen.dart';
import 'package:fms/presentation/screens/splash/splash_screen.dart';
import 'package:fms/presentation/screens/splsh/splash-screen.dart';
import 'package:fms/presentation/screens/take5/onsite_risks/dangers_screen.dart';
import 'package:fms/presentation/screens/take5/Step1/take5_step1.dart';
import 'package:fms/presentation/screens/take5/step2/take5_step2.dart';
import 'package:fms/presentation/screens/take5/unloading/unloading_screen.dart';
import 'package:fms/presentation/screens/terms_and_conditions/terms_and_conditions_screen.dart';
import 'package:fms/presentation/screens/truck_login/truck_login_screen.dart';
import 'package:fms/presentation/screens/user_login/user_login_screen.dart';
import 'package:fms/presentation/screens/waiting_plant/waiting_plant_screen.dart';
import 'package:fms/presentation/screens/weight/weight_screen.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../data/models/location_model/location_model.dart';
import '../injection_container.dart';
import '../utilis/dialogs/message_dialog.dart';

Color getTimerColor(int elapsedTime) {
  if (elapsedTime < 300) return Colors.green; // أقل من 5 دقائق
  if (elapsedTime < 900) return Colors.orange; // أقل من 15 دقيقة
  return Colors.red; // أكثر من 15 دقيقة
}

final validRoutes = {
  PreCheckScreen.routeName,
  TripsWidget.routeName,
  SplashWidget.routeName,
  PreCheckToolsScreen.routeName,
  Take5Step1Screen.routeName,
  RiskSelectionScreen.routeName,
  Take5Step2Screen.routeName,
  TripsScreen.routeName,
  TripDetailsPage.routeName,
  WeightDetailsPage.routeName,
  TruckSelectionScreen.routeName,
  CarInspectionScreen.routeName,
  UnloadingScreen.routeName,
  WaitingPlantScreen.routeName,
  NotificationScreen.routeName,
  TermsAndConditionsScreen.routeName,
  UserLoginScreen.routeName,
  SplashScreen.routeName,
  FuelScreen.routeName,
  PlantMaintenanceScreen.routeName,
};


void logOut(BuildContext context, bool isAdmin,
    {bool shouldShowDialog = false}) async {
  if (shouldShowDialog) {
    showMessageDialog(
        context: context,
        isSucceeded: false,
        warning: true,
        message: "هل أنت متأكد أنك تريد تسجيل الخروج؟",
        onPressedOk: () async {
          final service = FlutterBackgroundService();
          service.invoke('stopService');
          final result = await sl<AppRepository>().clearUserData();
          result.fold((l) => print(l.message), (r) {
            Navigator.of(context).pushNamedAndRemoveUntil(
                UserLoginScreen.routeName, (Route<dynamic> route) => false,
                arguments: isAdmin);
          });
        });
  } else {
    // لو المتغير false، قم بالتنقل مباشرة بدون عرض الديالوج
    Navigator.of(context).pushNamedAndRemoveUntil(
      UserLoginScreen.routeName,
      (Route<dynamic> route) => false,
      arguments: isAdmin,
    );
  }
  SharedPreferences.getInstance().then((value) async {
    await value.reload();
    return value.clear();
  });
}


void logOutFuelMaintenance(BuildContext context, bool isAdmin,
    {bool shouldShowDialog = false}) async {
  if (shouldShowDialog) {
    showMessageDialog(
        context: context,
        isSucceeded: false,
        warning: true,
        message: "هل أنت متأكد أنك تريد تسجيل الخروج؟",
        onPressedOk: () async {
          final service = FlutterBackgroundService();
          service.invoke('stopService');
          Navigator.of(context).pushNamedAndRemoveUntil(
              UserLoginScreen.routeName, (Route<dynamic> route) => false,
              arguments: isAdmin);
        });
  } else {
    // لو المتغير false، قم بالتنقل مباشرة بدون عرض الديالوج
    Navigator.of(context).pushNamedAndRemoveUntil(
      UserLoginScreen.routeName,
          (Route<dynamic> route) => false,
      arguments: isAdmin,
    );
  }
}



Future<Map<String, dynamic>> sortLocationsAndGetMinDistance(
    List<LocationModel> locations) async {
  Position currentPosition = await Geolocator.getCurrentPosition();

  List<LocationModel> sortedLocations = List.from(locations);
  double minDistance = double.maxFinite;

  sortedLocations.sort((a, b) {
    double distA = Geolocator.distanceBetween(
      currentPosition.latitude,
      currentPosition.longitude,
      a.lat!,
      a.lng!,
    );
    if (distA < minDistance) minDistance = distA;

    double distB = Geolocator.distanceBetween(
      currentPosition.latitude,
      currentPosition.longitude,
      b.lat!,
      b.lng!,
    );
    if (distB < minDistance) minDistance = distB;

    return distA.compareTo(distB);
  });

  return {
    'sortedLocations': sortedLocations,
    'minDistance': minDistance,
  };
}
