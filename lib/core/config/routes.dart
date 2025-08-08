import 'package:flutter/material.dart';
import 'package:fms/presentation/screens/take5/mission/mission_screen.dart';
import '../../presentation/screens/driver_shipments/driver_shipments.dart';
import '../../presentation/screens/fuel/fuel_screen.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/maintenance/maintenance_screen.dart';
import '../../presentation/screens/notification/notification_screen.dart';
import '../../presentation/screens/on_Road/trip.dart';
import '../../presentation/screens/plant_maintenance_screen/plant_maintenance_screen.dart';
import '../../presentation/screens/precheck/precheck_screen.dart';
import '../../presentation/screens/precheck_tools/precheck_tools_screen.dart';
import '../../presentation/screens/selected_sub_trip/sub_trip_details_screen.dart';
import '../../presentation/screens/splash/splash_screen.dart';
import '../../presentation/screens/splsh/splash-screen.dart';
import '../../presentation/screens/take5/onsite_risks/dangers_screen.dart';
import '../../presentation/screens/take5/loading/loading_screen.dart';
import '../../presentation/screens/take5/Step1/take5_step1.dart';
import '../../presentation/screens/take5/step2/take5_step2.dart';
import '../../presentation/screens/terms_and_conditions/terms_and_conditions_screen.dart';
import '../../presentation/screens/truck_login/truck_login_screen.dart';
import '../../presentation/screens/take5/unloading/unloading_screen.dart';
import '../../presentation/screens/truck_logout/truck_logout.dart';
import '../../presentation/screens/user_login/user_login_screen.dart';
import '../../presentation/screens/waiting_plant/waiting_plant_screen.dart';
import '../../presentation/screens/weight/weight_screen.dart';


class AppRoutes {
  static Route onGenerateRoutes(RouteSettings settings) {
    switch (settings.name) {

      // case SplashScreen.routeName:
      //   return _materialRoute(const SplashScreen(), SplashScreen.routeName);

      case PreCheckScreen.routeName:
        return _materialRoute(const PreCheckScreen(), PreCheckScreen.routeName);

      case MyShipments.routeName:
        return _materialRoute(const MyShipments(), MyShipments.routeName);

      // case OnRoadScreen.routeName:
      //   return _materialRoute(const OnRoadScreen(), OnRoadScreen.routeName);

      case TripsWidget.routeName:
        return _materialRoute(const TripsWidget(), TripsWidget.routeName);

      case SplashWidget.routeName:
        return _materialRoute(SplashWidget(), SplashWidget.routeName);

      case PreCheckToolsScreen.routeName:
        return _materialRoute(PreCheckToolsScreen(), PreCheckToolsScreen.routeName);

      case Take5Step1Screen.routeName:
        return _materialRoute(Take5Step1Screen(),Take5Step1Screen.routeName);

      case RiskSelectionScreen.routeName:
        return _materialRoute(RiskSelectionScreen(),RiskSelectionScreen.routeName);

      case Take5Step2Screen.routeName:
        return _materialRoute(Take5Step2Screen(),Take5Step2Screen.routeName);

      case TripsScreen.routeName:
        return _materialRoute(TripsScreen(),TripsScreen.routeName);

      case TripDetailsPage.routeName:
        return _materialRoute(TripDetailsPage(tripId:settings.arguments as int,),TripDetailsPage.routeName);

      case WeightDetailsPage.routeName:
        return _materialRoute(WeightDetailsPage(),WeightDetailsPage.routeName);


      case TruckSelectionScreen.routeName:
        return _materialRoute(TruckSelectionScreen(),TruckSelectionScreen.routeName);

      case CarInspectionScreen.routeName:
        return _materialRoute(CarInspectionScreen(),CarInspectionScreen.routeName);


      case UnloadingScreen.routeName:
        return _materialRoute(UnloadingScreen(),UnloadingScreen.routeName);

      case LoadingScreen.routeName:
        return _materialRoute(LoadingScreen(),LoadingScreen.routeName);

      case  MissionScreen.routeName:
        return _materialRoute(MissionScreen(),MissionScreen.routeName);


      case WaitingPlantScreen.routeName:
        return _materialRoute(WaitingPlantScreen(),WaitingPlantScreen.routeName);

      case NotificationScreen.routeName:

        return _materialRoute(NotificationScreen(),NotificationScreen.routeName);

      case TermsAndConditionsScreen.routeName:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (context) => TermsAndConditionsScreen(
            navigationFrom: args['navigationFrom'],
            isAdmin: args['isAdmin'],
          ),
        );

      case UserLoginScreen.routeName:
        return _materialRoute(UserLoginScreen(isAdmin:settings.arguments as bool ,),UserLoginScreen.routeName);

      case SplashScreen.routeName:
        return _materialRoute(SplashScreen(),SplashScreen.routeName);

      case FuelScreen.routeName:
        return _materialRoute(FuelScreen(),FuelScreen.routeName);
      case PlantMaintenanceScreen.routeName:
        return _materialRoute(PlantMaintenanceScreen(),FuelScreen.routeName);
      case TruckLogoutScreen.routeName:
        return _materialRoute(TruckLogoutScreen(),TruckLogoutScreen.routeName);

      default:
      // If there is no such named route in the switch statement, e.g. /third
        return _materialRoute(
            const Scaffold(
              body: SafeArea(
                child: Center(
                  child: Text('Route Error'),
                ),
              ),
            ),
            '404');
    }
  }

  static Route<dynamic> _materialRoute(Widget view, String routeName) {
    return MaterialPageRoute(
      settings: RouteSettings(name: routeName),
      builder: (_) => view,
    );
  }
}