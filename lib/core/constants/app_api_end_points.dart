import 'package:fms/core/constants/app_constants.dart';


class AppEndpoints {
  AppEndpoints._();
  static final String baseUrl = AppConstants.env?['API_URL'] ??'';

  static final String userLogin = '$baseUrl/DriverAPI/userLogin';
  static final String currentTrip = '$baseUrl/TripAPI/GetCurrentTripForDriver';
  static final String adminLogin = '$baseUrl/LoginAPI/adminLogin';
  static final String refreshTokenAPI = '$baseUrl/DriverAPI/refreshToken';
  static final String getTruckCollection = '$baseUrl/TruckAPI/truckCollection';
  static final String getTermsAndConditions= '$baseUrl/LoginAPI/GetTermsOfConditions';
  static final String acceptTermsAndConditions= '$baseUrl/LoginAPI/AcceptConditions';
  static final String installTruck= '$baseUrl/TruckAPI/assignTruck';
  static final String getTrips= '$baseUrl/DriverAPI/activeTripsSummary';
  static final String getUserInfo= '$baseUrl/LoginAPI/adminInfo';
  static final String getSubTripDetails= '$baseUrl/DriverAPI/activetripDetails';
  static final String getTools= '$baseUrl/TripAPI/toolsPreCheck';
  static final String getPreCheckQuestions= '$baseUrl/TripAPI/getPreCheck';
  static final String postToolsResult= '$baseUrl/TripAPI/postPreCheckAnswers';
  static final String leavePlant= '$baseUrl/TripAPI/leavePlant';
  static final String showTenNotifications= '$baseUrl/TruckAPI/ShowTenNotifications';
  static final String confirmConvertTrip= '$baseUrl/TripAPI/covertedSeen';
  static final String mobileToken= '$baseUrl/DriverAPI/mobileToken';
  static final String getWeightInfo= '$baseUrl/TripAPI/getWeightInfo';
  static final String getMalFunctions= '$baseUrl/TripAPI/truckFaults';
  static final String getTruckMaintenanceResult= '$baseUrl/TripAPI/getTruckMaintenanceResult';
  static final String sendLoadingDriverComment= '$baseUrl/TripAPI/sendLoadingDriverComment';
  static final String getStopOptions= '$baseUrl/TripAPI/getStopOptions';
  static final String getFuelData= '$baseUrl/TripAPI/getFuelData';
  static final String getTake5Data= '$baseUrl/TripAPI/getTake5Data';
  static final String sendMaintenanceStartTime= '$baseUrl/TripAPI/sendMaintenanceStartTime';
  static final String sendMaintenanceEndTime= '$baseUrl/TripAPI/sendMaintenanceEndTime';
  static final String sendTake5Data= '$baseUrl/TripAPI/sendTake5DataByStage';
  static final String sendFuelData= '$baseUrl/TripAPI/sendFuelData';
  static final String getMaintenanceData= '$baseUrl/TripAPI/getMaintenanceData';
  static final String sendStopData= '$baseUrl/TripAPI/sendStopData';
  static final String sendStartMaintenance= '$baseUrl/TripAPI/startMaintenance';
  static final String sendEndMaintenance= '$baseUrl/TripAPI/endMaintenance';
  static final String tripStarting = '$baseUrl/TripAPI/TripStarting';
  static final String sendTripUpdate = '$baseUrl/TripAPI/SendTripUpdate';
  static final String sendOfflineTripAllSteps = '$baseUrl/TripAPI/SendOfflineTripAllSteps';
  static final String checkTripStatus = '$baseUrl/TripAPI/CheckTripStatus';
  static final String isRequestApproved = '$baseUrl/TripAPI/IsRequestApproved';
  static final String sendUserToken = '$baseUrl/LoginAPI/refreshToken';
  static final String preCheck = '$baseUrl/PreCheck/GetPreCheckQuestionAnswers';
  static final String sendPreCheckAnswers = '$baseUrl/PreCheck/addTrepPrecheck';
  static final String getLastMobileVersion= '$baseUrl/MobileApi/MobileVersion';
  static final String sendTruckStatus= '$baseUrl/TruckAPI/truckStatus';
  static final String startTrip= '$baseUrl/TripAPI/startTrip';
  static final String sendArrivalData= '$baseUrl/TripAPI/truckArrivalData';
}
