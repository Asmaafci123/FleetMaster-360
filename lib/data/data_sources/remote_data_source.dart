import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/data/data_sources/secure_storage.dart';
import '../../core/constants/app_api_end_points.dart';
import '../../core/constants/app_strings.dart';
import '../../core/error/exceptions.dart';
import '../models/responses/admin_login_response/admin_login_response.dart';
import '../models/responses/get_all_risks/get_all_risks_response.dart';
import '../models/responses/get_assigned_trips/get_assigned_trips_response.dart';
import '../models/responses/get_current_trip/get_current_trip_response.dart';
import '../models/responses/get_trcuk_list/get_truck_collection_response.dart';
import '../models/responses/user_login_reponse/user_login_response.dart';
import 'package:http/http.dart' as http;

abstract class RemoteDataSource {
  Future<UserLoginResponseModel> loginUser(
      {required int driverNumber, required String password});

  Future<AdminLoginResponseModel> loginAdmin(
      {required int adminNumber,
      required String password,
      required int languageId});

  Future<GetTucksCollectionResponseModel> getTruckCollection({
    required int adminNumber,
    required int languageId,
    String? token,
  });
  Future<GetAssignedTripsResponseModel> getAssignedTrips(
      {required int driverNumber});

  Future<GetCurrentTripResponseModel> getCurrentTrip(
      {required int driverNumber});

  Future<GetAllRisksResponseModel> getAllRisks();
  Future<void> refreshUserToken(int? languageCode);
  Future<String> getTermsAndConditions({
    required int languageId,
    String? token,
  });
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
      GetAssignedTripsResponseModel getAssignedTripsResponseModel =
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
      {required int driverNumber}) async {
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
      GetCurrentTripResponseModel getCurrentTripResponseModel =
          GetCurrentTripResponseModel.fromJson(result);
      return getCurrentTripResponseModel;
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
  Future<GetAllRisksResponseModel> getAllRisks() async {
    final response = await client.get(
      Uri.parse(AppEndpoints.getAllRisks),
      headers: {
        'Content-Type': 'application/json',
      },
    );
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      GetAllRisksResponseModel getAllRisksResponseModel =
          GetAllRisksResponseModel.fromJson(result);
      return getAllRisksResponseModel;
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
  Future<AdminLoginResponseModel> loginAdmin(
      {required int adminNumber,
      required String password,
      required int languageId}) async {
    final response = await client.post(Uri.parse(AppEndpoints.adminLogin),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(
          {
            "userNumber": adminNumber,
            "password": password,
            "languageId": languageId
          },
        ));
    print( {
      "userNumber": adminNumber,
      "password": password,
      "languageId": languageId
    });
    print(response.statusCode);
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      AdminLoginResponseModel adminLoginResponseModel =
          AdminLoginResponseModel.fromJson(result);
      return adminLoginResponseModel;
    } else {
      Map<String, dynamic> result = jsonDecode(response.body);
      if (result.isNotEmpty && result['message'] != null) {
        throw ServerException(result['message']);
      } else {
        throw ServerException(AppStrings.someThingWentWrong.tr());
      }
    }
  }

  @override
  Future<GetTucksCollectionResponseModel> getTruckCollection({
    required int adminNumber,
    required int languageId,
    String? token,
  }) async {
    final response = await client.post(
      Uri.parse(AppEndpoints.getTruckCollection),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(
        {"userNumber": adminNumber, "languageId": languageId},
      ),
    );
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      GetTucksCollectionResponseModel getTucksCollectionResponseModel =
          GetTucksCollectionResponseModel.fromJson(result);
      return getTucksCollectionResponseModel;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return getTruckCollection(
        adminNumber: adminNumber,
        languageId: languageId,
        token: AppConstants.accessToken,
      );
    } else {
      Map<String, dynamic> result = jsonDecode(response.body);
      if (result.isNotEmpty && result['message'] != null) {
        throw ServerException(result['message']);
      } else {
        throw ServerException(AppStrings.someThingWentWrong.tr());
      }
    }
  }

  @override
  Future<void> refreshUserToken(int? languageCode) async {
    final response = await client.post(
      Uri.parse(AppEndpoints.refreshTokenAPI)
          .replace(queryParameters: {"languageId": languageCode.toString()}),
      body: jsonEncode({
        "accessToken": AppConstants.accessToken,
        "refreshToken": AppConstants.refreshToken
      }),
      headers: {
        'Content-Type': 'application/json',
      },
    );
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      final secureStorage = SecureStorageImpl();
      secureStorage.deleteSecureData('user accessToken');
      secureStorage.writeSecureData(
          'user accessToken', result['data']['accessToken']);
      AppConstants.accessToken =
          await secureStorage.readSecureData('user accessToken');
      AppConstants.refreshToken =
          await secureStorage.readSecureData('user refreshToken');
    } else if (response.statusCode == 401) {
      Map<String, dynamic> result = jsonDecode(response.body);
      if (result.isNotEmpty && result['message'] != null) {
        throw ServerException(result['message']);
      } else {
        throw ServerException(AppStrings.someThingWentWrong.tr());
      }
    } else {
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  @override
  Future<String> getTermsAndConditions({
    required int languageId,
    String? token,
  }) async {

    final response = await client.get(
      Uri.parse(AppEndpoints.getTermsAndConditions)
          .replace(queryParameters: {"languageId": languageId}),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      return result['data'];
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return getTermsAndConditions(
        languageId: languageId,
        token: AppConstants.accessToken,
      );
    } else {
      Map<String, dynamic> result = jsonDecode(response.body);
      if (result.isNotEmpty && result['message'] != null) {
        throw ServerException(result['message']);
      } else {
        throw ServerException(AppStrings.someThingWentWrong.tr());
      }
    }
  }
}
