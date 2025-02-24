import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import '../../core/constants/app_api_end_points.dart';
import '../../core/constants/app_strings.dart';
import '../../core/error/exceptions.dart';
import '../models/responses/get_all_risks/get_all_risks_response.dart';
import '../models/responses/get_assigned_trips/get_assigned_trips_response.dart';
import '../models/responses/get_current_trip/get_current_trip_response.dart';
import '../models/responses/user_login_reponse/user_login_response.dart';
import 'package:http/http.dart' as http;

abstract class RemoteDataSource {
  Future<UserLoginResponseModel> loginUser(
      {required int driverNumber, required String password});

  Future<GetAssignedTripsResponseModel> getAssignedTrips(
      {required int driverNumber});

  Future<GetCurrentTripResponseModel> getCurrentTrip(
      {required int driverNumber});

  Future<GetAllRisksResponseModel> getAllRisks();
}

class RemoteDataSourceImpl extends RemoteDataSource {
  final http.Client client;
  RemoteDataSourceImpl({required this.client});

  @override
  Future<UserLoginResponseModel> loginUser({
    required int driverNumber,
    required String password,
  }) async {
    // String response =
    //     await rootBundle.loadString('assets/endpoints/login_response.json');
    final response = await client.post(Uri.parse(AppEndpoints.userLogin),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(
          {
            "userNumber": driverNumber,
            "password": password,
          },
        ));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      UserLoginResponseModel loginResponseModel =
          UserLoginResponseModel.fromJson(result);
      return loginResponseModel;
    } else {
      Map<String, dynamic> result = jsonDecode(response.body);
      if (result.isNotEmpty && result['message'] != null) {
        throw ServerException(result['message']);
      } else {
        throw ServerException(AppStrings.somethingWentWrong.tr());
      }
    }
  }

  @override
  Future<GetAssignedTripsResponseModel> getAssignedTrips(
      {required int driverNumber}) async {
    final response = await client.post(Uri.parse(AppEndpoints.userLogin),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(
          {
            "driverNumber": driverNumber,
          },
        ));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      GetAssignedTripsResponseModel getAssignedTripsResponseModel=
          GetAssignedTripsResponseModel.fromJson(result);
      return getAssignedTripsResponseModel;
    } else {
      Map<String, dynamic> result = jsonDecode(response.body);
      if (result.isNotEmpty && result['message'] != null) {
        throw ServerException(result['message']);
      } else {
        throw ServerException(AppStrings.somethingWentWrong.tr());
      }
    }
  }
  @override
  Future<GetCurrentTripResponseModel> getCurrentTrip(
      {required int driverNumber})async
  {
    final response = await client.post(Uri.parse(AppEndpoints.currentTrip),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(
          {
            "driverNumber": driverNumber,
          },
        ));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      GetCurrentTripResponseModel getCurrentTripResponseModel  =
      GetCurrentTripResponseModel.fromJson(result);
      return getCurrentTripResponseModel ;
    } else {
      Map<String, dynamic> result = jsonDecode(response.body);
      if (result.isNotEmpty && result['message'] != null) {
        throw ServerException(result['message']);
      } else {
        throw ServerException(AppStrings.somethingWentWrong.tr());
      }
    }
  }
  @override
  Future<GetAllRisksResponseModel> getAllRisks()async
  {
    final response = await client.get(Uri.parse(AppEndpoints.getAllRisks),
        headers: {
          'Content-Type': 'application/json',
        },);
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      GetAllRisksResponseModel getAllRisksResponseModel =
      GetAllRisksResponseModel.fromJson(result);
      return getAllRisksResponseModel ;
    } else {
      Map<String, dynamic> result = jsonDecode(response.body);
      if (result.isNotEmpty && result['message'] != null) {
        throw ServerException(result['message']);
      } else {
        throw ServerException(AppStrings.somethingWentWrong.tr());
      }
    }
  }
}
