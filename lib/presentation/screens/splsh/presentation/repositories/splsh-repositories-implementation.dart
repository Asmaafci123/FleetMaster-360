import 'dart:convert';

import 'package:geolocator/geolocator.dart';

import '../../../../../core/constants/app_constants.dart';
import '../../../../../core/error/bad_request_error.dart';
import '../../../../../core/error/base_error.dart';
import '../../../../../core/error/custom_error.dart';
import '../../../../../data/data_sources/sqlite.dart';
import '../../../../../data/models/user_data_model/user_data_model.dart';
import '../../../on_Road/http_service.dart';
import '../../../../../data/models/empty_result_model.dart';
import '../../../../../data/models/trips_model.dart';
import '../../../on_Road/repository/core_repo.dart';
import '../../../on_Road/results.dart';

// TODO: I comment this class , till the API is ready @AzharOmar
class SplashRepositoryImplementation {
  final httpCall = HttpService();

  Future<Result<RemoteResultModel<dynamic>>> allRisk() async {
    print(
        "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++");
    print("1");
    print(
        "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++");
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.always) {
      permission = await Geolocator.requestPermission();
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      print(
          "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++");
      print("2");
      print(
          "++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++");
      final driverDataDB = await DBHelper.getData('driver_data');
      UserDataModel? userMobileData;
//    print(driverDataDB);
      if (driverDataDB.isNotEmpty) {
        userMobileData = UserDataModel.fromJson(driverDataDB.first);
      }
      var lat = '';
      var long = '';
      lat = position.latitude.toString() ?? '';
      long = position.longitude.toString() ?? '';
      var userData = {
        "Risk_ID": 0,
        "Risk_AR": "2344",
        "Risk_EN": "nohaaaaaaa",
        "Lat": "27.15895",
        "Long": "31.2439333",
        "Comment": "01-02-3009",
        "Active": false,
        "Shipment_ID": AppConstants.currentSubTrip?.tripId??"0",
        "MobileNumber": AppConstants.userModel?.userNumber??"0",
        "country": "Egypt",
        "Company": "Cement",
        "Destination": ""
      };
      final response = await CoreRepository.request(
          url: AppConstants.allRiskUrl,
          method: HttpMethod.POST,
          converter: null,
          data: userData);
      if (response.hasDataOnly) {
        final res = response.data;
        final _data = RemoteResultModel.fromJson(res);
        if (_data.flag) {
          final res = _data.data;
          TripsModel newData = TripsModel.fromJson({"data": res});
          if (newData.data.isNotEmpty) {
            await DBHelper.deleteAll('cemex_risk');
            for (var element in newData.data) {
              var newElement = element.toJson();
              DBHelper.insert('cemex_risk', newElement);
            }
          }
          return Result(data: _data);
        } else {
          final msg = _data.message;
          return Result(error: CustomError(message: msg));
        }
      }
      if (response.hasErrorOnly) {
        if (response.error is BadRequestError) {
          BaseError? error = response.error;
          return Result(error: CustomError(message: ""));
        }
        return Result(error: CustomError(message: response.error.toString()));
      } else {
        return Result(error: CustomError(message: response.error.toString()));
      }
    } else {
      return Result(error: CustomError(message: ""));
    }
  }
}
