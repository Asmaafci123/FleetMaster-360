class AppEndpoints {
  // add a private constructor to prevent this class being instantiated
  // e.g. invoke `LocalStorageKey()` accidentally
  AppEndpoints._();
  // the properties are static so that we can use them without a class instance
  // e.g. can be retrieved by `LocalStorageKey.saveUserId`.
  static const String baseUrl = 'https://more4u.cemex.com.eg/fmstesting/api';
  static const String userLogin = '$baseUrl/DriverAPI/userLogin';
  static const String currentTrip = '$baseUrl/TripAPI/GetCurrentTripForDriver';
  static const String getAllRisks = 'http://20.86.97.165/hazard/api/Shipment/AllRisk';
  static const String adminLogin = '$baseUrl/LoginAPI/adminLogin';
  static const String refreshTokenAPI = 'http://20.86.97.165/hazard/api/Shipment/AllRisk';
  static const String getTruckCollection = '$baseUrl/TruckAPI/truckCollection';
  static const String getTermsAndConditions= '$baseUrl/LoginAPI/GetTermsOfConditions';
  static const String acceptTermsAndConditions= '$baseUrl/LoginAPI/AcceptConditions';
  static const String installTruck= '$baseUrl/TruckAPI/assignTruck';
  static const String getTrips= '$baseUrl/DriverAPI/activeTripsSummary';
  static const String getUserInfo= '$baseUrl/LoginAPI/adminInfo';
  static const String getSubTripDetails= '$baseUrl/DriverAPI/activetripDetails';
  static const String getTools= '$baseUrl/TripAPI/toolsPreCheck';
  static const String getPreCheckQuestions= '$baseUrl/TripAPI/getPreCheck';
  static const String postToolsResult= '$baseUrl/TripAPI/postPreCheckAnswers';
  static const String leavePlant= '$baseUrl/TripAPI/leavePlant';
  static const String showTenNotifications= '$baseUrl/TruckAPI/ShowTenNotifications';

  static const String getWeightInfo= '$baseUrl/TripAPI/getWeightInfo';
  static const String getMalFunctions= '$baseUrl/TripAPI/truckFaults';
  static const String getTruckMaintenanceResult= '$baseUrl/TripAPI/getTruckMaintenanceResult';
  static const String sendLoadingDriverComment= '$baseUrl/TripAPI/sendLoadingDriverComment';
  static const String getStopOptions= '$baseUrl/TripAPI/getStopOptions';
  static const String getFuelData= '$baseUrl/TripAPI/getFuelData';
  static const String getTake5Data= '$baseUrl/TripAPI/getTake5Data';
  static const String sendMaintenanceStartTime= '$baseUrl/TripAPI/sendMaintenanceStartTime';
  static const String sendMaintenanceEndTime= '$baseUrl/TripAPI/sendMaintenanceEndTime';
  static const String sendTake5Data= '$baseUrl/TripAPI/sendTake5Data';
  static const String sendFuelData= '$baseUrl/TripAPI/sendFuelData';
  static const String getMaintenanceData= '$baseUrl/TripAPI/getMaintenanceData';
  static const String sendStopData= '$baseUrl/TripAPI/sendStopData';
  static const String sendStartMaintenance= '$baseUrl/TripAPI/startMaintenance';
  static const String sendEndMaintenance= '$baseUrl/TripAPI/endMaintenance';
  static const String tripStarting = '$baseUrl/TripAPI/TripStarting';
  static const String sendTripUpdate = '$baseUrl/TripAPI/SendTripUpdate';
  static const String sendOfflineTripAllSteps = '$baseUrl/TripAPI/SendOfflineTripAllSteps';
  static const String checkTripStatus = '$baseUrl/TripAPI/CheckTripStatus';
  static const String isRequestApproved = '$baseUrl/TripAPI/IsRequestApproved';
  static const String sendUserToken = '$baseUrl/LoginAPI/refreshToken';
  static const String preCheck = '$baseUrl/PreCheck/GetPreCheckQuestionAnswers';
  static const String sendPreCheckAnswers = '$baseUrl/PreCheck/addTrepPrecheck';
  static const String getLastMobileVersion= '$baseUrl/MobileApi/MobileVersion';
  static const String sendTruckStatus= '$baseUrl/TruckAPI/truckStatus';
  static const String startTrip= '$baseUrl/TripAPI/startTrip';
  static const String sendArrivalData= '$baseUrl/TripAPI/truckArrivalData';
}
