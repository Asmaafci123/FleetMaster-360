import 'dart:convert';
import 'package:geolocator/geolocator.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/bad_request_error.dart';
import '../../../../core/error/custom_error.dart';
import '../../../../data/data_sources/shared_preferences.dart';
import '../../../../data/data_sources/sqlite.dart';
import '../../../../data/models/job_site_model/job_site_model.dart';
import '../../../../data/models/risk_add_model/risk_add_model.dart';
import '../../../../data/models/risk_model/risk_model.dart';
import '../../../../data/models/user_data_model/user_data_model.dart';
import '../../../../core/error/error_handler.dart';
import '../http_service.dart';
import '../../../../data/models/empty_result_model.dart';
import '../../../../data/models/jobsite_list.dart';
import '../../../../data/models/trips_model.dart';
import 'package:geolocator/geolocator.dart';
import '../results.dart';
import 'core_repo.dart';


abstract class TripRepository {
  Future<Result<dynamic>> completeShipment(Position loc, UserDataModel? userData);
  Future<Result<dynamic>> addHazarData(Position newRisk);
  Future<Result<dynamic>> doneHazarData(RiskModel risk);
  Future<Result<dynamic>> removeHazarData(RiskModel risk);
  Future<Result<dynamic>> mobileSupport();
  Future<Result<dynamic>> getJobSiteRisks(Position loc, UserDataModel? userData);
  Future<Result<dynamic>> getRisksByJobSite(Position loc, UserDataModel? userData,JobSiteModel jobSite);

}

class TripRepositoryImplementation implements TripRepository {
  final httpCall = HttpService();

  @override
  @override
  Future<Result<RemoteResultModel<dynamic>>> completeShipment(
      Position currentPosition,UserDataModel? userData) async {

    var newRisk =
    {
      "Risk_ID": 0,
      "Risk_AR": "2344",
      "Risk_EN": "complete",
      "Lat": currentPosition.latitude.toString(),
      "Long": currentPosition.longitude.toString(),
      "Comment": "01-02-3009",
      "Active": "false",
      "Shipment_ID": userData?.shipmentId,
      "MobileNumber": userData?.mobile,
      "country": userData?.country,
      "Company": userData?.company,
      "Destination": userData?.destination
    };
    final response = await CoreRepository.request(
      url: "http://20.86.97.165/hazard/api/Shipment/Complete",
      method: HttpMethod.POST,
      converter: null,
      data: newRisk,
    );

    if (response.hasDataOnly) {
      final res = response.data;
      final _data = RemoteResultModel.fromJson(res);
      if (_data.flag) {
        DBHelper.update('driver_data', null, 'shipmentId');
        await DBHelper.deleteAll('cemex_risk');
        CacheHelper.removeData(key: 'shipmentId');
        AppConstants.shipmentId = "";

        TripsModel newData = TripsModel.fromJson({"data": _data.data});
      //   TripsModel newData = TripsModel.fromJson({"data": [
      //     {
      //       "Risk_ID": 0,
      //       "Risk_AR": 2344,
      //       "Risk_EN": "nohaaaaaaa",
      //       "Lat": 27.15895,
      //       "Long": 31.2439333,
      //       "Comment": "01-02-3009",
      //       "Active": false,
      //       "Shipment_ID": null,
      //       "MobileNumber": "+201099200491",
      //       "country": "Egypt",
      //       "Company": "Safety",
      //       "Destination": "أسماء"},
      //   ]});
        for (var element in newData.data) {
          DBHelper.insert('cemex_risk', element.toJson());
        }
        return Result(data: _data);
      } else {
        return Result(error: CustomError(message: _data.message));
      }
    }

    if (response.hasErrorOnly) {
      if (response.error is BadRequestError) {
        return Result(error: CustomError(message: ""));
      }
      return Result(error: CustomError(message: ErrorHelper().getErrorMessage(response.error!)));
    }

    // ✅ Add a default return statement to avoid null return
    return Result(error: CustomError(message: "Unknown error occurred"));
  }

  @override
  Future<Result<RemoteResultModel<dynamic>>> addHazarData(
      Position newPosition) async {

    UserDataModel? userData;
    final driverDataDB = await DBHelper.getData('driver_data');

    if (driverDataDB.isNotEmpty) {
      userData = UserDataModel.fromJson(driverDataDB.first);
    }

    RiskAddModel newRisk = RiskAddModel(
      risk_ID: 0,
      lat: newPosition.latitude.toString(),
      long: newPosition.longitude.toString(),
      mobileNumber: userData?.mobile ?? "N/A",  // ✅ Default value
      shipmentId: userData?.shipmentId ?? "N/A",
      country: userData?.country ?? "Unknown",
      company: userData?.company ?? "Unknown",
    );


    final response = await CoreRepository.request(
      url: AppConstants.addHazard,
      method: HttpMethod.POST,
      converter: null,
      data: newRisk.toJson()
    );

    if (response.hasDataOnly) {
      final res = response.data;
      final _data = RemoteResultModel<int>.fromJson(res);

      if (_data.flag) {
        print("###############################################################");
        print(_data);
        return Result(data: _data);
      } else {
        return Result(error: CustomError(message: _data.message), data: null);
      }
    }

    if (response.hasErrorOnly) {
      if (response.error is BadRequestError) {
        return Result(error: CustomError(message: "Invalid request"), data: null);
      }

      return Result(
        error: CustomError(
          message: ErrorHelper().getErrorMessage(response.error!),
        ), data: null,
      );
    }

    return Result(error: CustomError(message: "Unknown error occurred"), data: null);
  }

  @override
  Future<Result<RemoteResultModel<dynamic>>> doneHazarData(
      RiskModel risk) async {

    UserDataModel? userData;
    var dataDB = await DBHelper.getData('trip_risk');
    final driverDataDB = await DBHelper.getData('driver_data');

    if (driverDataDB.isNotEmpty) {
      userData = UserDataModel.fromJson(driverDataDB.first);
    }

    RiskAddModel newRisk = RiskAddModel(
      risk_ID: risk.risk_ID,  // ✅ Safe conversion
      lat: risk.lat,
      long: risk.long,
      mobileNumber: userData?.mobile ?? "",
      shipmentId: userData?.shipmentId ?? "N/A",
      country: userData?.country ?? "Unknown",
      company: userData?.company ?? "Unknown",
    );

    List<Map<String, dynamic>> list = [];

    for (var riskData in dataDB) {
      list.add(RiskAddModel.fromJson(riskData).toJson());
    }

    list.add(newRisk.toJson());


    final response = await CoreRepository.request(
      url: AppConstants.doneHazard,
      method: HttpMethod.POST,
      converter: null,
      data: json.encode(list.isEmpty ? [newRisk.toJson()] : list),  // ✅ Safe encoding
    );
    if (response.hasDataOnly) {
      final res = response.data;
      final _data = RemoteResultModel<int>.fromJson(res);

      if (_data.flag) {
        await DBHelper.deleteAll('trip_risk');
        return Result(data: _data, error: CustomError(message: _data.message));
      } else {
        newRisk=newRisk.copyWith(status: 'Done');
        await DBHelper.insert('trip_risk', newRisk.toJson());
        return Result(error: CustomError(message: _data.message), data: null);
      }
    }

    if (response.hasErrorOnly) {
      newRisk=newRisk.copyWith(status: 'Done');
      await DBHelper.insert('trip_risk', newRisk.toJson());

      if (response.error is BadRequestError) {
        return Result(error: CustomError(message: "Invalid request"), data: null);
      }

      return Result(
        error: CustomError(
          message: ErrorHelper().getErrorMessage(response.error!),
        ), data: null,
      );
    }

    return Result(error: CustomError(message: "Unknown error occurred"), data: null);
  }


  @override
  Future<Result<RemoteResultModel<dynamic>>> removeHazarData(
      RiskModel risk) async {

    UserDataModel? userData;
    final driverDataDB = await DBHelper.getData('driver_data');

    if (driverDataDB.isNotEmpty) {
      userData = UserDataModel.fromJson(driverDataDB.first);
    }

    RiskAddModel newRisk = RiskAddModel(
      risk_ID: risk.risk_ID,
      lat: risk.lat,
      long: risk.long,
      mobileNumber: userData?.mobile ?? "",
      shipmentId: userData?.shipmentId ?? "N/A",
      country: userData?.country ?? "Unknown",
      company: userData?.company ?? "Unknown",
    );

    print("***************************************************************");
    print(newRisk.toJson());
    print("***************************************************************");
    final response = await CoreRepository.request(
      url: AppConstants.addHazard,
      method: HttpMethod.DELETE,  // ✅ Use DELETE method
      converter: null,
      data: newRisk.toJson(),
    );
    print("++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++");
    print(response);
    print("++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++");
    if (response.hasDataOnly) {
      final res = response.data;
      final _data = RemoteResultModel<int>.fromJson(res);

      if (_data.flag) {
        // await DBHelper.deleteByStatus('trip_risk', 'Remove');
        return Result(data: _data, error: null);
      } else {
        return Result(error: CustomError(message: _data.message), data: null);
      }
    }

    if (response.hasErrorOnly) {
      if (response.error is BadRequestError) {
        return Result(error: CustomError(message: "Invalid request"), data: null);
      }

      return Result(
        error: CustomError(
          message: ErrorHelper().getErrorMessage(response.error!),
        ), data: null,
      );
    }

    return Result(error: CustomError(message: "Unknown error occurred"), data: null);
  }


  @override
  Future<Result<dynamic>> mobileSupport() async {
    UserDataModel? userData;
    final driverDataDB = await DBHelper.getData('driver_data');

    if (driverDataDB.isNotEmpty) {
      userData = UserDataModel.fromJson(driverDataDB.first);
    }
    var data = {
      "Risk_ID": 0,
      "Risk_AR": "2344",
      "Risk_EN": "complete",
      "Lat": '',
      "Long": '',
      "Comment": "01-02-3009",
      "Active": "false",
      "Shipment_ID":userData?.shipmentId ?? "N/A",
      "MobileNumber":  userData?.mobile ?? "",
      "country": userData?.country ?? "Unknown",
      "Company": userData?.company ?? "Unknown",
    };

    final response = await CoreRepository.request(
      url: AppConstants.MobileSupportUrl,
      method: HttpMethod.POST,
      converter: null,
      data: data,
    );

    if (response.hasDataOnly) {
      final _data = RemoteResultModel<String>.fromJson(response.data);

      if (_data.flag && _data.data.isNotEmpty) {
        await DBHelper.update('driver_data', _data.data, 'supportNo');
      }

      return Result(data: _data.data, error: CustomError(message: ""));
    }

    if (response.hasErrorOnly) {
      return Result(
        error: CustomError(
          message: ErrorHelper().getErrorMessage(response.error!),
        ),
        data: null,
      );
    }

    return Result(error: CustomError(message: "Unknown error occurred"), data: null);
  }


  @override
  Future<Result<dynamic>> getJobSiteRisks(
      Position position,
      UserDataModel? driverData
      ) async {

    var userData = {
      "Risk_ID": 0,
      "Risk_AR": "2344",
      "Risk_EN": "complete",
      "Lat": position.latitude.toString(),
      "Long": position.longitude.toString(),
      "Comment": "01-02-3009",
      "Active": "false",
      "Shipment_ID": "0",
      "MobileNumber": driverData?.mobile.toString(),
      "Country":  driverData?.country ?? "Unknown",
      "Company":  driverData?.company ?? "Unknown"
    };

    final response = await CoreRepository.request(
        url: AppConstants.JobSiteRiskUrl,
        method: HttpMethod.POST,
        converter: null,
        data: userData
    );

    if (response.hasDataOnly) {
      final _data = RemoteResultModel.fromJson(response.data);

      if (_data.flag && _data.data != null) {
        JobSiteList newData = JobSiteList.fromJson({"data": _data.data});
        return Result(data: newData, error: CustomError(message: ''));
      } else {
        return Result(error: CustomError(message: _data.message), data: null);
      }
    }

    if (response.hasErrorOnly) {
      if (response.error is BadRequestError) {
        return Result(error: CustomError(message: "Invalid request. Please check your data."), data: null);
      }
      return Result(error: CustomError(message: ErrorHelper().getErrorMessage(response.error!)), data: null);
    }

    return Result(error: CustomError(message: "Unknown error occurred"), data: null);
  }


  @override
  Future<Result<dynamic>> getRisksByJobSite(
      Position position,
      UserDataModel? driverData,
      JobSiteModel? jobSite
      ) async {
    // Construct request payload


    var userData = {
      "Risk_ID": 0,
      "Risk_AR": "2344",
      "Risk_EN": "complete",
      "Lat": position.latitude.toString(),
      "Long": position.longitude.toString(),
      "Comment": "01-02-3009",
      "Active": "false",
      "Shipment_ID": "0",
      "MobileNumber": driverData?.mobile.toString(),
      "Country": driverData?.country ?? "Unknown",
      "Company": driverData?.company ?? "Unknown",
      "JobSite": jobSite?.jobSiteId
    };

    // API Call
    final response = await CoreRepository.request(
        url: AppConstants.JobSiteRiskListUrl,
        method: HttpMethod.POST,
        converter: null,
        data: userData
    );

    if (response.hasDataOnly) {
      final _data = RemoteResultModel.fromJson(response.data);

      if (_data.flag && _data.data != null) {
        JobSiteList newData = JobSiteList.fromJson({"data": _data.data});
        return Result(data: newData, error: CustomError(message: ''));
      } else {
        return Result(error: CustomError(message: _data.message), data: null);
      }
    }

    if (response.hasErrorOnly) {
      if (response.error is BadRequestError) {
        return Result(error: CustomError(message: "Invalid request. Please check your data."), data: null);
      }
      return Result(error: CustomError(message: ErrorHelper().getErrorMessage(response.error!)), data: null);
    }

    return Result(error: CustomError(message: "Unknown error occurred"), data: null);
  }

}
