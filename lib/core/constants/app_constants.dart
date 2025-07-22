
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:fms/data/models/location_model/location_model.dart';
import 'package:fms/data/models/sub_trip/sub_trip.dart';
import 'package:fms/data/models/take5_data_model/take5_data_model.dart';
import 'package:fms/data/models/trip_model/trip_model.dart';
import 'package:fms/data/models/truck_model/truck_model.dart';
import 'package:fms/logic/truck_installations/truck_cubit.dart';

import '../../data/models/onsite_risk_model/onsite_risk_model.dart';
import '../../data/models/question_model/question_model.dart';
import '../../data/models/stop_model/stop_model.dart';
import '../../data/models/user_data_model/user_data_model.dart';
import '../../data/models/user_model/user_model.dart';


class AppConstants {
  AppConstants._();

  static var scaffoldKey = GlobalKey<ScaffoldState>();
  static var navigatorKey = GlobalKey<NavigatorState>();

  // static late User user;
  // static late Trip trip;
  // static late TripDestinationArrivedModel dar;
  //static late bool mobileData;

// text styles
//   static final titleTextStyle = TextStyle(
//     color: AppColors.whiteGreyColor,
//     fontSize: 16.sp,
//     fontFamily: "Cairo",
//     fontWeight: FontWeight.w700,
//   );

  // static final backgroundService = FlutterBackgroundService();
  //  static startBackgroundService() async {
  //    if(!await backgroundService.isRunning()){
  //      await backgroundService.startService();
  //    }
  //  }
  //  static sendDataToBackgroudnService(double distance) async {
  //    backgroundService.invoke('startTrip',{
  //      'trip':AppConstants.trip.toJson(),
  //      'user':AppConstants.user.toJson(),
  //      'distance':distance,
  //    });
  //  }

  // static stopService()async
  // {
  //   var isRunning = await backgroundService.isRunning();
  //   if (isRunning == true) {
  //     backgroundService.invoke("stopService");
  //   }
  // }
  static DateTime? startShowViolationsDateTime;
  static DateTime? startPreCheckDateTime;
  static DateTime? startStepOneDateTime;
  static DateTime? startStepTwoDateTime;
  static String lastAndroidMobileVersion = '';
  static String lastIOSMobileVersion = '';
  static String shipmentId = '';
  static UserDataModel? userDataRef;
  static String TAG = 'azhar >>>>>>';
  static String APP_NAME = 'journeyhazard';

// URL
  static String baseUrl = "http://20.86.97.165/hazard/api";
  static String loginUrl = baseUrl + '/Shipment/Update';
  static String addHazard = "https://more4u.cemex.com.eg/fmstesting/api/HazardRisk/Add";
  static String doneHazard = "https://more4u.cemex.com.eg/fmstesting/api/HazardRisk/Update";
  static String completeShipmentUrl = baseUrl + '/Shipment/Complete';
  static String allRiskUrl = "https://more4u.cemex.com.eg/fmstesting/api/HazardRisk/AllRisk";
  static String allCountriesUrl = baseUrl + '/risk/CountryList';
  static String MobileSupportUrl = baseUrl + '/Risk/SupportByCountry';
  static String JobSiteRiskUrl = baseUrl + '/JobsiteRisk/GetJobsites';
  static String JobSiteRiskListUrl = baseUrl + '/JobsiteRisk/GetRiskByJobsite';
  static String destinationsUrl = baseUrl + '/risk/Destination';


  static String FONT_FAMILY = 'Almarai';
  static String MAP_API_KEY = 'AIzaSyBVZcghBdxyoRcpEIJ69V5uOfn_nK2kKSY';
  static String KEY_FIRST_START = '${APP_NAME}KEY_FIRST_START';
  static String KEY_FIRE_BASE_TOKEN = '${APP_NAME}KEY_FIRE_BASE_TOKEN';
  static String KEY_CALENDAR_ID = '${APP_NAME}CALENDAR_ID';

  static String SESSION_STATUS_DRAFT = 'Draft';
  static String SESSION_STATUS_CONFIRMED = 'Draft';
  static String SESSION_STATUS_CANCELLED = 'Draft';
  static String SESSION_STATUS_PENDING = 'Pending';
  static String SHHNATY_BACK_GROUND = 'assets/images/splash.png';
  static String SHHNATY_LOGO = 'assets/images/cemex.jpg';
  static String EDIT_MODE = 'edit';
  static String ADD_MODE = 'add';

  static String USER_TYPE_PT = 'PT';
  static String USER_TYPE_CLIENT = 'Client';
  static bool? termsAndConditionsAccept;
  static String? accessToken;
  static String? refreshToken;
  static int? userNumber;
  static TruckModel? installedTruck;
  static String? termsAndConditions;
  static UserModel? userModel;
  static String? deviceId;
  static int? languageId = 2;
  static SubTripModel? currentSubTrip;
  static DateTime? maintenanceStartDateTime;
  static TripModel? currentParentTrip;
  static StopModel? stopModel;
  static Take5DataModel? take5dataModel;
  static LocationModel? plant;
  static DateTime? plantMaintenanceStartTime;
  static DateTime? loadingUnLoadingDateTime;
  static int  userUnSeenNotificationCount=0;
  static double? lastDistance=0;
}