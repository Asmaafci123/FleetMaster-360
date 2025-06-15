import 'dart:convert';
import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/data/data_sources/secure_storage.dart';
import 'package:fms/data/models/answered_take5_questions/answered_take5_questions.dart';
import 'package:fms/data/models/onsite_risk_model/onsite_risk_model.dart';
import 'package:fms/data/models/responses/get_notification_response/get_notification_response.dart';
import 'package:fms/data/models/responses/get_weight_response/get_weight_response.dart';
import 'package:fms/data/models/un_loading_model/un_loading_model.dart';
import '../../core/constants/app_api_end_points.dart';
import '../../core/constants/app_strings.dart';
import '../../core/error/exceptions.dart';
import '../models/responses/get_all_risks/get_all_risks_response.dart';
import '../models/responses/get_assigned_trips/get_assigned_trips_response.dart';
import '../models/responses/get_current_trip/get_current_trip_response.dart';
import '../models/responses/get_fuel_data_response/get_fuel_data_response.dart';
import '../models/responses/get_maintenance_data_reponse/get_maintenance_data_response.dart';
import '../models/responses/get_precheck_questions_response/get_precheck_questions_response.dart';
import '../models/responses/get_start_sub_trip_response/get_sub_trip_start_response.dart';
import '../models/responses/get_stop_options_response/get_stop_options_response.dart';
import '../models/responses/get_sub_trip_details_response/get_sub_trip_details_response.dart';
import '../models/responses/get_take5_response/get_take5_response.dart';
import '../models/responses/get_tools_response/get_tools_response.dart';
import '../models/responses/get_trcuk_list/get_truck_collection_response.dart';
import '../models/responses/get_trips_response/get_trips_response.dart';
import '../models/responses/get_truck_faults_response/get_truck_faults_response.dart';
import '../models/responses/get_truck_maintenance_result_response/get_truck_maintenance_result_response.dart';
import '../models/responses/get_user_info_response/get_user_info_response.dart';
import '../models/responses/post_tools_result_response/post_tools_result_response.dart';
import '../models/responses/send_fuel_data_response/send_fuel_data_response.dart';
import '../models/responses/send_start_time_response/send_start_time_response.dart';
import '../models/responses/send_take5_response/send_take5_response.dart';
import '../models/responses/truck_installation_response/truck_installation_response.dart';
import 'package:http/http.dart' as http;
import '../models/responses/user_login_response/user_login_response.dart';
import '../models/truck_model/truck_model.dart';

abstract class RemoteDataSource {
  Future<UserLoginResponseModel> loginUser(
      {required int userNumber,
      required String password,
      required String? deviceId,
      required bool? isAdmin,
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

  Future<bool> acceptTermsAndConditions({
    required String userNumber,
    required int languageId,
    required bool isAdmin,
    String? token,
  });

  Future<InstallTruckResponseModel> installTruck(
      {required String userNumber,
      required int languageId,
      required String truckNumber,
      required String truckId,
      required String truckPhoneNumber,
      String? token,
      required String deviceId});

  Future<GetTripsResponseModel> getTrips({
    required String driverNumber,
    required int languageId,
    required String truckId,
    String? token,
  });

  Future<GetSubTripDetailsResponseModel> getSubTripDetails({
    required String userNumber,
    required int languageId,
    required String truckId,
    required int tripId,
    String? token,
  });

  Future<GetUserInfoResponseModel> getUserInfo({
    required int userNumber,
    required int languageId,
    String? token,
  });

  Future<GetSubTripStartResponse> startSubTip({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  });

  Future<GetToolsResponseModel> getTools({
    required int userNumber,
    required int languageId,
    required String truckId,
    required int tripId,
    String? token,
  });

  Future<PostToolsResultResponseModel> postToolsResult({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required List<int> questionIds,
    required double lat,
    required double lng,
    required int category,
    required DateTime date,
    String? token,
  });

  Future<GetPreCheckQuestionsResponseModel> getPreCheckQuestions({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  });

  Future<PostToolsResultResponseModel> postPreCheckResult({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required List<int> questionIds,
    required double lat,
    required double lng,
    required int category,
    required DateTime date,
    String? token,
  });

  Future<GetTruckFaultsResponseModel> getTruckFaults({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    String? token,
  });

  Future<GetTruckMaintenanceResultResponseModel> getTruckMaintenanceResult({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    String? token,
  });

  Future<String> sendLoadingDriverComment({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    required String loadingDriverComment,
    String? token,
  });
  Future<GetStopOptionsResponseModel> getStopOptions({
    required int languageId,
    String? token,
  });

  Future<GetFuelDataResponse> getFuelData({
    required int userNumber,
    required int languageId,
    String? token,
  });

  Future<SendFuelDataResponse> sendFuelData({
    required int userNumber,
    required int languageId,
    required String gasStationId,
    required double numberOfKilometers,
    required double doubleFuelQuantityInnLiters,
    required double fuelCost,
    required String cashPaymentMethodId,
    required String driverComment,
    required List<File> numberOfKilometersImages,
    required List<File> images,
    required double lat,
    required double lng,
    required String truckId,
    required String tripId,
    String? token,
  });

  Future<SendStartTimeResponse> sendStopStartTime(
      {required int userNumber,
      required int languageId,
      required String causeOfFailure,
      required String wayOfDeal,
      required String driverComment,
      required double lat,
      required double lng,
      required String truckId,
      required String tripId,
      required String type,
      required String responsibleOption,
      String? token,
      required DateTime? startTime});

  Future<String> sendStopEndTime({
    required int userNumber,
    required int languageId,
    required String causeOfFailure,
    required String wayOfDeal,
    required String driverComment,
    required double lat,
    required double lng,
    required String truckId,
    required String tripId,
    required String type,
    required String responsibleOption,
    String? token,
  });

  Future<GetMaintenanceDataResponse> getMaintenanceData({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  });

  Future<GetTake5ResponseModel> getTake5Data({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required int tripLocationId,
    String? token,
  });

  Future<SendTake5ResponseModel> sendTake5Data({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    AnsweredTake5QuestionsModel? step1,
    AnsweredTake5QuestionsModel? step2,
    List<OnSiteRiskModel>? onSiteRisks,
    Take5UnLoadingModel? unLoading,
    required int tripLocationId,
    String? token,
  });
  Future<String> sendArrivalData({
    required String truckId,
    required int userNumber,
    required String parentTrip,
    required String subTrip,
    required double lat,
    required double lng,
    required DateTime dateTime,
    required int languageId,
    required int locationId,
    String? token,
  });

  Future<String> sendMaintenanceStartTime({
    required String truckId,
    required int userNumber,
    required String parentTrip,
    required double lat,
    required double lng,
    required DateTime dateTime,
    required int languageId,
    String? token,
  });

  Future<String> sendMaintenanceEndTime({
    required String truckId,
    required int userNumber,
    required String parentTrip,
    required double lat,
    required double lng,
    required DateTime dateTime,
    required int languageId,
    String? token,
  });

  Future<PostToolsResultResponseModel> postHealthResult({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required List<int> questionIds,
    required double lat,
    required double lng,
    required int category,
    required DateTime date,
    String? token,
  });

  Future<String> leavePlant({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    required DateTime date,
    String? token,
  });

  Future<GetWeightResponseModel> getWeightInfo({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  });

  Future<String> logoutTruck({
    required int userNumber,
    required int languageId,
    required TruckModel? installedTruck,
    String? token,
  });

  Future<GetNotificationResponseModel> getNotification({
    required int userNumber,
    required int languageId,
    required String truckId,
    String? token,
  });
}

class RemoteDataSourceImpl extends RemoteDataSource {
  final http.Client client;
  RemoteDataSourceImpl({required this.client});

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
  Future<UserLoginResponseModel> loginUser(
      {required int userNumber,
      required String password,
      required String? deviceId,
      required bool? isAdmin,
      required int languageId}) async {
    final http.Response response;
    if (isAdmin == true) {
      response = await client.post(Uri.parse(AppEndpoints.adminLogin),
          headers: {
            'Content-Type': 'application/json',
          },
          body: jsonEncode(
            {
              "userNumber": userNumber,
              "password": password,
              "languageId": languageId,
              "deviceId": deviceId
            },
          ));
    } else {
      response = await client.post(Uri.parse(AppEndpoints.userLogin),
          headers: {
            'Content-Type': 'application/json',
          },
          body: jsonEncode(
            {
              "userNumber": userNumber,
              "password": password,
              "languageId": languageId,
            },
          ));
    }

    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      UserLoginResponseModel userLoginResponseModel =
          UserLoginResponseModel.fromJson(result);
      return userLoginResponseModel;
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
          .replace(queryParameters: {"languageId": languageId.toString()}),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      return result['data']["text"];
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

  @override
  Future<bool> acceptTermsAndConditions({
    required String userNumber,
    required int languageId,
    required bool isAdmin,
    String? token,
  }) async {
    final response = await client.post(
      Uri.parse(AppEndpoints.acceptTermsAndConditions)
          .replace(queryParameters: {
        "userNumber": userNumber,
        "LanguageId": languageId.toString(),
        "isAdmin": isAdmin.toString(),
      }),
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
      return acceptTermsAndConditions(
          userNumber: userNumber,
          languageId: languageId,
          token: AppConstants.accessToken,
          isAdmin: isAdmin);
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
  Future<InstallTruckResponseModel> installTruck(
      {required String userNumber,
      required int languageId,
      required String truckNumber,
      required String truckId,
      required String truckPhoneNumber,
      String? token,
      required String deviceId}) async {
    final response = await client.post(Uri.parse(AppEndpoints.installTruck),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          "userNumber": userNumber,
          "languageId": languageId,
          "truckNumber": truckNumber,
          "truckId": truckId,
          "deviceId": deviceId,
          "truckPhoneNumber": truckPhoneNumber,
        }));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      InstallTruckResponseModel installTruckResponseModel =
          InstallTruckResponseModel.fromJson(result);
      return installTruckResponseModel;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return installTruck(
        userNumber: userNumber,
        languageId: languageId,
        truckNumber: truckNumber,
        truckId: truckId,
        truckPhoneNumber: truckPhoneNumber,
        deviceId: deviceId,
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
  Future<GetTripsResponseModel> getTrips({
    required String driverNumber,
    required int languageId,
    required String truckId,
    String? token,
  }) async {
    final response = await client.post(Uri.parse(AppEndpoints.getTrips),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          "userNumber": int.parse(driverNumber),
          "languageId": languageId,
          "truckId": truckId
        }));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      GetTripsResponseModel getTripsResponseModel =
          GetTripsResponseModel.fromJson(result);
      return getTripsResponseModel;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return getTrips(
        driverNumber: driverNumber,
        languageId: languageId,
        truckId: truckId,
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
  Future<GetUserInfoResponseModel> getUserInfo({
    required int userNumber,
    required int languageId,
    String? token,
  }) async {
    final response = await client.post(Uri.parse(AppEndpoints.getUserInfo),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(
          {
            "userNumber": userNumber,
            "languageId": languageId,
          },
        ));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      GetUserInfoResponseModel getUserInfoResponseModel =
          GetUserInfoResponseModel.fromJson(result);
      return getUserInfoResponseModel;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return getUserInfo(
        userNumber: userNumber,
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
  Future<GetSubTripDetailsResponseModel> getSubTripDetails({
    required String userNumber,
    required int languageId,
    required String truckId,
    required int tripId,
    String? token,
  }) async {
    final response =
        await client.post(Uri.parse(AppEndpoints.getSubTripDetails),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
            body: jsonEncode(
              {
                "userNumber": int.parse(userNumber),
                "truckId": truckId,
                "tripId": tripId.toString(),
                "languageId": languageId,
              },
            ));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      GetSubTripDetailsResponseModel getSubTripDetailsResponseModel =
          GetSubTripDetailsResponseModel.fromJson(result);
      return getSubTripDetailsResponseModel;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return getSubTripDetails(
        userNumber: userNumber,
        languageId: languageId,
        truckId: truckId,
        tripId: tripId,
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
  Future<GetToolsResponseModel> getTools({
    required int userNumber,
    required int languageId,
    required String truckId,
    required int tripId,
    String? token,
  }) async {
    final response = await client.post(Uri.parse(AppEndpoints.getTools),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(
          {
            "userNumber": userNumber,
            "truckId": truckId,
            "tripId": tripId.toString(),
            "languageId": languageId,
          },
        ));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      GetToolsResponseModel getToolsResponseModel =
          GetToolsResponseModel.fromJson(result);
      return getToolsResponseModel;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return getTools(
        userNumber: userNumber,
        languageId: languageId,
        truckId: truckId,
        tripId: tripId,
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
  Future<PostToolsResultResponseModel> postToolsResult({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required List<int> questionIds,
    required double lat,
    required double lng,
    required int category,
    required DateTime date,
    String? token,
  }) async {
    final response = await client.post(Uri.parse(AppEndpoints.postToolsResult),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(
          {
            "userNumber": userNumber,
            "truckId": truckId,
            "tripId": tripId,
            "languageId": languageId,
            "questionIds": questionIds,
            "lat": lat,
            "lng": lng,
            "category": category,
            "date": date.toIso8601String(),
          },
        ));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      PostToolsResultResponseModel postToolsResultResponseModel =
          PostToolsResultResponseModel.fromJson(result);
      return postToolsResultResponseModel;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return postToolsResult(
        userNumber: userNumber,
        languageId: languageId,
        truckId: truckId,
        tripId: tripId,
        questionIds: questionIds,
        lat: lat,
        lng: lng,
        category: category,
        date: date,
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
  Future<GetPreCheckQuestionsResponseModel> getPreCheckQuestions({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  }) async {
    final response =
        await client.post(Uri.parse(AppEndpoints.getPreCheckQuestions),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
            body: jsonEncode(
              {
                "userNumber": userNumber,
                "truckId": truckId,
                "tripId": tripId,
                "languageId": languageId,
              },
            ));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      GetPreCheckQuestionsResponseModel getPreCheckQuestionsResponseModel =
          GetPreCheckQuestionsResponseModel.fromJson(result);
      return getPreCheckQuestionsResponseModel;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return getPreCheckQuestions(
        userNumber: userNumber,
        languageId: languageId,
        truckId: truckId,
        tripId: tripId,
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
  Future<PostToolsResultResponseModel> postPreCheckResult({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required List<int> questionIds,
    required double lat,
    required double lng,
    required int category,
    required DateTime date,
    String? token,
  }) async {
    final response = await client.post(Uri.parse(AppEndpoints.postToolsResult),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(
          {
            "userNumber": userNumber,
            "truckId": truckId,
            "tripId": tripId,
            "languageId": languageId,
            "questionIds": questionIds,
            "lat": lat,
            "lng": lng,
            "category": category,
            "date": date.toIso8601String(),
          },
        ));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      PostToolsResultResponseModel postToolsResultResponseModel =
          PostToolsResultResponseModel.fromJson(result);
      return postToolsResultResponseModel;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return postToolsResult(
        userNumber: userNumber,
        languageId: languageId,
        truckId: truckId,
        tripId: tripId,
        questionIds: questionIds,
        lat: lat,
        lng: lng,
        category: category,
        date: date,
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
  Future<GetTruckFaultsResponseModel> getTruckFaults({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    String? token,
  }) async {
    final response = await client.post(Uri.parse(AppEndpoints.getMalFunctions),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(
          {
            "userNumber": userNumber,
            "truckId": truckId,
            "tripId": tripId,
            "languageId": languageId,
            "lat": lat,
            "lng": lng,
          },
        ));
    print(jsonEncode(
      {
        "userNumber": userNumber,
        "truckId": truckId,
        "tripId": tripId,
        "languageId": languageId,
        "lat": lat,
        "lng": lng,
      },
    ));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      GetTruckFaultsResponseModel getTruckFaultsResponseModel =
          GetTruckFaultsResponseModel.fromJson(result);
      print(getTruckFaultsResponseModel.data.startTime);
      return getTruckFaultsResponseModel;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return getTruckFaults(
        userNumber: userNumber,
        languageId: languageId,
        truckId: truckId,
        tripId: tripId,
        lat: lat,
        lng: lng,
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
  Future<GetTruckMaintenanceResultResponseModel> getTruckMaintenanceResult({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    String? token,
  }) async {
    final response =
        await client.post(Uri.parse(AppEndpoints.getTruckMaintenanceResult),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
            body: jsonEncode(
              {
                "userNumber": userNumber,
                "truckId": truckId,
                "tripId": tripId,
                "languageId": languageId,
                "lat": lat,
                "lng": lng,
              },
            ));
    print("########################################################");
    print(
      {
        "userNumber": userNumber,
        "truckId": truckId,
        "tripId": tripId,
        "languageId": languageId,
        "lat": lat,
        "lng": lng,
      },
    );
    print("########################################################");
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      GetTruckMaintenanceResultResponseModel
          getTruckMaintenanceResultResponseModel =
          GetTruckMaintenanceResultResponseModel.fromJson(result);
      print("########################################################");
      print(getTruckMaintenanceResultResponseModel);
      print("########################################################");
      return getTruckMaintenanceResultResponseModel;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return getTruckMaintenanceResult(
        userNumber: userNumber,
        languageId: languageId,
        truckId: truckId,
        tripId: tripId,
        lat: lat,
        lng: lng,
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
  Future<String> sendLoadingDriverComment({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    required String loadingDriverComment,
    String? token,
  }) async {
    final response =
        await client.post(Uri.parse(AppEndpoints.sendLoadingDriverComment),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
            body: jsonEncode(
              {
                "userNumber": userNumber,
                "truckId": truckId,
                "tripId": tripId,
                "languageId": languageId,
                "lat": lat,
                "lng": lng,
                "loadingDriverComment": loadingDriverComment
              },
            ));
    print('@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@');
    print(jsonEncode(
      {
        "userNumber": userNumber,
        "truckId": truckId,
        "tripId": tripId,
        "languageId": languageId,
        "lat": lat,
        "lng": lng,
        "loadingDriverComment": loadingDriverComment
      },
    ));
    print('@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@');
    print(response.body);
    print('@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@');
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      return result['data'];
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return sendLoadingDriverComment(
          userNumber: userNumber,
          languageId: languageId,
          truckId: truckId,
          tripId: tripId,
          lat: lat,
          lng: lng,
          token: AppConstants.accessToken,
          loadingDriverComment: loadingDriverComment);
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
  Future<GetStopOptionsResponseModel> getStopOptions({
    required int languageId,
    String? token,
  }) async {
    final response = await client.post(Uri.parse(AppEndpoints.getStopOptions),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(
          {
            "languageId": languageId,
          },
        ));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      GetStopOptionsResponseModel getStopOptionsResponseModel =
          GetStopOptionsResponseModel.fromJson(result);
      return getStopOptionsResponseModel;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return getStopOptions(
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
  Future<GetFuelDataResponse> getFuelData({
    required int userNumber,
    required int languageId,
    String? token,
  }) async {
    final response = await client.post(Uri.parse(AppEndpoints.getFuelData),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(
          {
            "languageId": languageId,
            "userNumber": userNumber,
          },
        ));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      GetFuelDataResponse getFuelDataResponse =
          GetFuelDataResponse.fromJson(result);
      return getFuelDataResponse;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return getFuelData(
        languageId: languageId,
        token: AppConstants.accessToken,
        userNumber: userNumber,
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
  Future<SendFuelDataResponse> sendFuelData({
    required int userNumber,
    required int languageId,
    required String gasStationId,
    required double numberOfKilometers,
    required double doubleFuelQuantityInnLiters,
    required double fuelCost,
    required String cashPaymentMethodId,
    required String driverComment,
    required List<File> numberOfKilometersImages,
    required List<File> images,
    required double lat,
    required double lng,
    required String truckId,
    required String tripId,
    String? token,
  }) async {
    var uri = Uri.parse(AppEndpoints.sendFuelData);
    var request = http.MultipartRequest('POST', uri);
    request.fields.addAll(
      {
        'userNumber': userNumber.toString(),
        'languageId': languageId.toString(),
        'gasStationId': gasStationId,
        'numberOfKilometers': numberOfKilometers.toString(),
        'doubleFuelQuantityInnLiters': doubleFuelQuantityInnLiters.toString(),
        'fuelCost': fuelCost.toString(),
        'cashPaymentMethodId': cashPaymentMethodId,
        'driverComment': driverComment,
        'tripId': tripId,
        'truckId': truckId,
        'lat': lat.toString(),
        'lng': lng.toString()
      },
    );
    for (var numberOfKilometersImage in numberOfKilometersImages) {
      request.files.add(
        await http.MultipartFile.fromPath(
          'numberOfKilometersImages',
          numberOfKilometersImage.path,
        ),
      );
    }
    for (var image in images) {
      request.files.add(
        await http.MultipartFile.fromPath(
          'images',
          image.path,
        ),
      );
    }
    var response = await request.send();
    final responseBody = await response.stream.bytesToString();
    final result = jsonDecode(responseBody);
    if (response.statusCode == 200) {
      SendFuelDataResponse sendFuelDataResponse =
          SendFuelDataResponse.fromJson(result);
      return sendFuelDataResponse;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return sendFuelData(
          languageId: languageId,
          token: AppConstants.accessToken,
          userNumber: userNumber,
          gasStationId: gasStationId,
          numberOfKilometers: numberOfKilometers,
          doubleFuelQuantityInnLiters: doubleFuelQuantityInnLiters,
          fuelCost: fuelCost,
          cashPaymentMethodId: cashPaymentMethodId,
          driverComment: driverComment,
          images: images,
          tripId: tripId,
          truckId: truckId,
          lat: lat,
          lng: lng,
          numberOfKilometersImages: numberOfKilometersImages);
    } else {
      if (result.isNotEmpty && result['message'] != null) {
        throw ServerException(result['message']);
      } else {
        throw ServerException(AppStrings.someThingWentWrong.tr());
      }
    }
  }

  @override
  Future<SendStartTimeResponse> sendStopStartTime(
      {required int userNumber,
      required int languageId,
      required String causeOfFailure,
      required String wayOfDeal,
      required String driverComment,
      required double lat,
      required double lng,
      required String truckId,
      required String tripId,
      required String type,
      required String responsibleOption,
      String? token,
      required DateTime? startTime}) async {
    final response =
        await client.post(Uri.parse(AppEndpoints.sendStartMaintenance),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
            body: jsonEncode(
              {
                "languageId": languageId,
                "userNumber": userNumber,
                "responsibleOption": responsibleOption,
                "causeOfFailure": causeOfFailure,
                "wayOfDeal": wayOfDeal,
                "driverComment": driverComment,
                "lat": lat,
                "lng": lng,
                "truckId": truckId,
                "tripId": tripId,
                "type": type,
                "startTime": startTime?.toIso8601String()
              },
            ));
    print("##############################################################");
    print(
      {
        "languageId": languageId,
        "userNumber": userNumber,
        "responsibleOption": responsibleOption,
        "causeOfFailure": causeOfFailure,
        "wayOfDeal": wayOfDeal,
        "driverComment": driverComment,
        "lat": lat,
        "lng": lng,
        "truckId": truckId,
        "tripId": tripId,
        "type": type,
        "startTime": startTime?.toIso8601String()
      },
    );
    print("##############################################################");
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      SendStartTimeResponse sendStartTimeResponse =
          SendStartTimeResponse.fromJson(result);
      print(sendStartTimeResponse);
      print("##############################################################");
      return sendStartTimeResponse;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return sendStopStartTime(
          languageId: languageId,
          token: AppConstants.accessToken,
          userNumber: userNumber,
          responsibleOption: responsibleOption,
          causeOfFailure: causeOfFailure,
          wayOfDeal: wayOfDeal,
          driverComment: driverComment,
          lat: lat,
          lng: lng,
          truckId: truckId,
          tripId: tripId,
          type: type,
          startTime: startTime);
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
  Future<String> sendStopEndTime({
    required int userNumber,
    required int languageId,
    required String causeOfFailure,
    required String wayOfDeal,
    required String driverComment,
    required double lat,
    required double lng,
    required String truckId,
    required String tripId,
    required String type,
    required String responsibleOption,
    String? token,
  }) async {
    final response =
        await client.post(Uri.parse(AppEndpoints.sendEndMaintenance),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
            body: jsonEncode(
              {
                "languageId": languageId,
                "userNumber": userNumber,
                "causeOfFailure": causeOfFailure,
                "wayOfDeal": wayOfDeal,
                "driverComment": driverComment,
                "lat": lat,
                "lng": lng,
                "truckId": truckId,
                "tripId": tripId,
                "type": type,
                "responsibleOption": responsibleOption
              },
            ));
    print("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
    print(
      {
        "languageId": languageId,
        "userNumber": userNumber,
        "causeOfFailure": causeOfFailure,
        "wayOfDeal": wayOfDeal,
        "driverComment": driverComment,
        "lat": lat,
        "lng": lng,
        "truckId": truckId,
        "tripId": tripId,
        "type": type,
        "responsibleOption": responsibleOption
      },
    );
    print("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
    print(response.body);
    print("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      return result['data'];
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return sendStopEndTime(
          languageId: languageId,
          token: AppConstants.accessToken,
          userNumber: userNumber,
          causeOfFailure: causeOfFailure,
          wayOfDeal: wayOfDeal,
          driverComment: driverComment,
          lat: lat,
          lng: lng,
          truckId: truckId,
          tripId: tripId,
          responsibleOption: responsibleOption,
          type: type);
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
  Future<GetMaintenanceDataResponse> getMaintenanceData({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  }) async {
    final response =
        await client.post(Uri.parse(AppEndpoints.getMaintenanceData),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
            body: jsonEncode(
              {
                "languageId": languageId,
                // "userNumber": userNumber,
                // "truckId":truckId,
                // "tripId":tripId
              },
            ));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      GetMaintenanceDataResponse getMaintenanceDataResponse =
          GetMaintenanceDataResponse.fromJson(result);
      print("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
      print(getMaintenanceDataResponse);
      print("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
      return getMaintenanceDataResponse;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return getMaintenanceData(
        languageId: languageId,
        token: AppConstants.accessToken,
        userNumber: userNumber,
        truckId: truckId,
        tripId: tripId,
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
  Future<GetTake5ResponseModel> getTake5Data({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required int tripLocationId,
    String? token,
  }) async {
    final response = await client.post(Uri.parse(AppEndpoints.getTake5Data),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(
          {
            "languageId": languageId,
            "userNumber": userNumber,
            "truckId": truckId,
            "tripId": tripId,
            "tripLocationId": tripLocationId
          },
        ));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      GetTake5ResponseModel getTake5ResponseModel =
          GetTake5ResponseModel.fromJson(result);
      return getTake5ResponseModel;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return getTake5Data(
          languageId: languageId,
          token: AppConstants.accessToken,
          userNumber: userNumber,
          truckId: truckId,
          tripId: tripId,
          tripLocationId: tripLocationId);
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
  Future<SendTake5ResponseModel> sendTake5Data({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    AnsweredTake5QuestionsModel? step1,
    AnsweredTake5QuestionsModel? step2,
    List<OnSiteRiskModel>? onSiteRisks,
    Take5UnLoadingModel? unLoading,
    required int tripLocationId,
    String? token,
  }) async {
    final response = await client.post(Uri.parse(AppEndpoints.sendTake5Data),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          "languageId": languageId,
          "userNumber": userNumber,
          "truckId": truckId,
          "tripId": tripId,
          "tripLocationId": tripLocationId,
          if (step1 != null) "step1": step1.toJson(),
          if (step2 != null) "step2": step2.toJson(),
          if (onSiteRisks != null)
            "onSiteRisks": onSiteRisks.map((risk) => risk.toJson()).toList(),
          if (unLoading != null) "unLoading": unLoading.toJson(),
        }));

    print(
        "@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
    print(jsonEncode({
      "languageId": languageId,
      "userNumber": userNumber,
      "truckId": truckId,
      "tripId": tripId,
      "tripLocationId": tripLocationId,
      if (step1 != null) "step1": step1.toJson(),
      if (step2 != null) "step2": step2.toJson(),
      if (onSiteRisks != null)
        "onSiteRisks": onSiteRisks.map((risk) => risk.toJson()).toList(),
      if (unLoading != null) "unLoading": unLoading.toJson(),
    }));
    print(
        "@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
    print(response.statusCode);
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      SendTake5ResponseModel sendTake5ResponseModel =
          SendTake5ResponseModel.fromJson(result);
      print(
          "@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
      print(sendTake5ResponseModel);
      print(
          "@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
      return sendTake5ResponseModel;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return sendTake5Data(
          languageId: languageId,
          token: AppConstants.accessToken,
          userNumber: userNumber,
          truckId: truckId,
          tripId: tripId,
          tripLocationId: tripLocationId,
          step1: step1,
          step2: step2,
          onSiteRisks: onSiteRisks);
    } else {
      Map<String, dynamic> result = jsonDecode(response.body);
      if (result.isNotEmpty && result['message'] != null) {
        throw ServerException(result['message']);
      } else {
        throw ServerException(AppStrings.someThingWentWrong.tr());
      }
    }
  }

  // @override
  // Future<String> sendTruckTracking({
  //   required String truckId,
  //   required double lat,
  //   required double lng,
  //   required DateTime dateTime,
  //   String? token,
  //   required int languageId,
  // }) async {
  //   final response = await client.post(Uri.parse(AppEndpoints.getTake5lData),
  //       headers: {
  //         'Content-Type': 'application/json',
  //         'Authorization': 'Bearer $token',
  //       },
  //       body: jsonEncode({
  //         "truckId": truckId,
  //         "lat": lat,
  //         "lng": lng,
  //         "dateTime": dateTime,
  //       }));
  //
  //   if (response.statusCode == 200) {
  //     Map<String, dynamic> result = jsonDecode(response.body);
  //     return result['message'];
  //   } else if (response.statusCode == 401) {
  //     await refreshUserToken(languageId);
  //     return sendTruckTracking(
  //         languageId: languageId,
  //         token: AppConstants.accessToken,
  //         truckId: truckId,
  //         lat: lat,
  //         lng: lng,
  //         dateTime: dateTime);
  //   } else {
  //     Map<String, dynamic> result = jsonDecode(response.body);
  //     if (result.isNotEmpty && result['message'] != null) {
  //       throw ServerException(result['message']);
  //     } else {
  //       throw ServerException(AppStrings.someThingWentWrong.tr());
  //     }
  //   }
  // }

  @override
  Future<String> sendArrivalData({
    required String truckId,
    required String parentTrip,
    required int userNumber,
    required String subTrip,
    required double lat,
    required double lng,
    required DateTime dateTime,
    required int languageId,
    required int locationId,
    String? token,
  }) async {
    final response = await client.post(Uri.parse(AppEndpoints.sendArrivalData),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          "userNumber": userNumber,
          "truckId": truckId,
          "parentTrip": parentTrip,
          "subTrip": subTrip,
          "lat": lat,
          "lng": lng,
          "locationId": locationId,
          "dateTime": dateTime.toIso8601String(),
          "languageId": languageId,
        }));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      return result['message'];
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return sendArrivalData(
          languageId: languageId,
          token: AppConstants.accessToken,
          truckId: truckId,
          userNumber: userNumber,
          lat: lat,
          lng: lng,
          locationId: locationId,
          parentTrip: parentTrip,
          subTrip: subTrip,
          dateTime: dateTime);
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
  Future<String> sendMaintenanceStartTime({
    required String truckId,
    required int userNumber,
    required String parentTrip,
    required double lat,
    required double lng,
    required DateTime dateTime,
    required int languageId,
    String? token,
  }) async {
    final response =
        await client.post(Uri.parse(AppEndpoints.sendMaintenanceStartTime),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
            body: jsonEncode({
              "userNumber": userNumber,
              "truckId": truckId,
              "parentTrip": parentTrip,
              "lat": lat,
              "lng": lng,
              "dateTime": dateTime.toIso8601String(),
              "languageId": languageId,
            }));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      return result['message'];
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return sendMaintenanceStartTime(
          languageId: languageId,
          token: AppConstants.accessToken,
          truckId: truckId,
          userNumber: userNumber,
          lat: lat,
          lng: lng,
          parentTrip: parentTrip,
          dateTime: dateTime);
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
  Future<String> sendMaintenanceEndTime({
    required String truckId,
    required int userNumber,
    required String parentTrip,
    required double lat,
    required double lng,
    required DateTime dateTime,
    required int languageId,
    String? token,
  }) async {
    final response =
        await client.post(Uri.parse(AppEndpoints.sendMaintenanceEndTime),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
            body: jsonEncode({
              "userNumber": userNumber,
              "truckId": truckId,
              "parentTrip": parentTrip,
              "lat": lat,
              "lng": lng,
              "dateTime": dateTime.toIso8601String(),
              "languageId": languageId,
            }));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      return result['message'];
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return sendMaintenanceStartTime(
          languageId: languageId,
          token: AppConstants.accessToken,
          truckId: truckId,
          userNumber: userNumber,
          lat: lat,
          lng: lng,
          parentTrip: parentTrip,
          dateTime: dateTime);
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
  Future<GetSubTripStartResponse> startSubTip({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  }) async {
    final response = await client.post(Uri.parse(AppEndpoints.startTrip),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          "userNumber": userNumber,
          "truckId": truckId,
          "tripId": tripId.toString(),
          "languageId": languageId,
        }));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      GetSubTripStartResponse getSubTripStartResponse =
          GetSubTripStartResponse.fromJson(result);
      return getSubTripStartResponse;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return startSubTip(
          languageId: languageId,
          token: AppConstants.accessToken,
          truckId: truckId,
          userNumber: userNumber,
          tripId: tripId);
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
  Future<PostToolsResultResponseModel> postHealthResult({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required List<int> questionIds,
    required double lat,
    required double lng,
    required int category,
    required DateTime date,
    String? token,
  }) async {
    final response = await client.post(Uri.parse(AppEndpoints.postToolsResult),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(
          {
            "userNumber": userNumber,
            "truckId": truckId,
            "tripId": tripId,
            "languageId": languageId,
            "questionIds": questionIds,
            "lat": lat,
            "lng": lng,
            "category": category,
            "date": date.toIso8601String(),
          },
        ));
    print("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
    print(
      jsonEncode(
        {
          "userNumber": userNumber,
          "truckId": truckId,
          "tripId": tripId,
          "languageId": languageId,
          "questionIds": questionIds,
          "lat": lat,
          "lng": lng,
          "category": category,
          "date": date.toIso8601String(),
        },
      ),
    );
    print("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      PostToolsResultResponseModel postToolsResultResponseModel =
          PostToolsResultResponseModel.fromJson(result);
      print("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
      print(postToolsResultResponseModel);
      print("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
      return postToolsResultResponseModel;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return postToolsResult(
        userNumber: userNumber,
        languageId: languageId,
        truckId: truckId,
        tripId: tripId,
        questionIds: questionIds,
        lat: lat,
        lng: lng,
        category: category,
        date: date,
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
  Future<String> leavePlant({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    required DateTime date,
    String? token,
  }) async {
    final response = await client.post(Uri.parse(AppEndpoints.leavePlant),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(
          {
            "userNumber": userNumber,
            "truckId": truckId,
            "tripId": tripId,
            "languageId": languageId,
            "lat": lat,
            "lng": lng,
            "date": date.toIso8601String(),
          },
        ));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      return result['message'];
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return leavePlant(
        userNumber: userNumber,
        languageId: languageId,
        truckId: truckId,
        tripId: tripId,
        lat: lat,
        lng: lng,
        date: date,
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
  Future<GetWeightResponseModel> getWeightInfo({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  }) async {
    final response = await client.post(Uri.parse(AppEndpoints.getWeightInfo),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(
          {
            "userNumber": userNumber,
            "truckId": truckId,
            "tripId": tripId,
            "languageId": languageId,
          },
        ));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      GetWeightResponseModel getWeightResponseModel =
          GetWeightResponseModel.fromJson(result);
      return getWeightResponseModel;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return getWeightInfo(
        userNumber: userNumber,
        languageId: languageId,
        truckId: truckId,
        tripId: tripId,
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
  Future<String> logoutTruck({
    required int userNumber,
    required int languageId,
    required TruckModel? installedTruck,
    String? token,
  }) async {
    final response = await client.post(Uri.parse(AppEndpoints.leavePlant),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(
          {
            "userNumber": userNumber,
            "installedTruck": installedTruck,
            "languageId": languageId,
          },
        ));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      return result['message'];
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return logoutTruck(
        userNumber: userNumber,
        languageId: languageId,
        installedTruck: installedTruck,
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
  Future<GetNotificationResponseModel> getNotification({
    required int userNumber,
    required int languageId,
    required String truckId,
    String? token,
  }) async {
    final response = await client.post(Uri.parse(AppEndpoints.showTenNotifications),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(
          {
            "userNumber": userNumber,
            "truckId": truckId,
            "languageId": languageId,
          },
        ));
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      GetNotificationResponseModel getNotificationResponseModel =
          GetNotificationResponseModel.fromJson(result);
      return getNotificationResponseModel;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return getNotification(
        userNumber: userNumber,
        languageId: languageId,
        truckId: truckId,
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
