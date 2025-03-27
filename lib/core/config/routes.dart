import 'package:flutter/material.dart';
import '../../presentation/screens/admin_login/admin_login_screen.dart';
import '../../presentation/screens/driver_shipments/driver_shipments.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/loading/loading_screen.dart';
import '../../presentation/screens/login/login_screen.dart';
import '../../presentation/screens/maintenance/maintenance_screen.dart';
import '../../presentation/screens/notification/notification_screen.dart';
import '../../presentation/screens/on_Road/trip.dart';
import '../../presentation/screens/precheck/precheck_screen.dart';
import '../../presentation/screens/precheck_tools/precheck_tools_screen.dart';
import '../../presentation/screens/selected_sub_trip/sub_trip_details_screen.dart';
import '../../presentation/screens/splash/splash_screen.dart';
import '../../presentation/screens/splsh/splash-screen.dart';
import '../../presentation/screens/take5/dangers_screen.dart';
import '../../presentation/screens/take5/take5_step1.dart';
import '../../presentation/screens/take5/take5_step2.dart';
import '../../presentation/screens/terms_and_conditions/terms_and_conditions_screen.dart';
import '../../presentation/screens/time_line.dart';
import '../../presentation/screens/truck_login/truck_login_screen.dart';
import '../../presentation/screens/unloading/unloading_screen.dart';
import '../../presentation/screens/waiting_plant/waiting_plant_screen.dart';


class AppRoutes {
  static Route onGenerateRoutes(RouteSettings settings) {
    switch (settings.name) {

      // case SplashScreen.routeName:
      //   return _materialRoute(const SplashScreen(), SplashScreen.routeName);
      case LoginScreen.routeName:
        return _materialRoute(const LoginScreen(), LoginScreen.routeName);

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

      case TripTimelineScreen.routeName:
        return _materialRoute(TripTimelineScreen(),TripTimelineScreen.routeName);


      case Take5Step1Screen.routeName:
        return _materialRoute(Take5Step1Screen(),Take5Step1Screen.routeName);

      case RiskSelectionScreen.routeName:
        return _materialRoute(RiskSelectionScreen(),RiskSelectionScreen.routeName);

      case Take5Step2Screen.routeName:
        return _materialRoute(Take5Step2Screen(),Take5Step2Screen.routeName);

      case TripScreen.routeName:
        return _materialRoute(TripScreen(),TripScreen.routeName);

      case TripDetailsPage.routeName:
        return _materialRoute(TripDetailsPage(),TripDetailsPage.routeName);

      case WeightDetailsPage.routeName:
        return _materialRoute(WeightDetailsPage(),WeightDetailsPage.routeName);


      case TruckSelectionScreen.routeName:
        return _materialRoute(TruckSelectionScreen(),TruckSelectionScreen.routeName);

      case CarInspectionScreen.routeName:
        return _materialRoute(CarInspectionScreen(),CarInspectionScreen.routeName);


      case UnloadingScreen.routeName:
        return _materialRoute(UnloadingScreen(),CarInspectionScreen.routeName);

      case WaitingPlantScreen.routeName:
        return _materialRoute(WaitingPlantScreen(),WaitingPlantScreen.routeName);

      case NotificationScreen.routeName:
        return _materialRoute(NotificationScreen(),NotificationScreen.routeName);

      case TermsAndConditionsScreen.routeName:
        return _materialRoute(TermsAndConditionsScreen(navigationFrom: settings.arguments as bool,),TermsAndConditionsScreen.routeName);

      case AdminLoginScreen.routeName:
        return _materialRoute(AdminLoginScreen(),AdminLoginScreen.routeName);

      case SplashScreen.routeName:
        return _materialRoute(SplashScreen(),SplashScreen.routeName);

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