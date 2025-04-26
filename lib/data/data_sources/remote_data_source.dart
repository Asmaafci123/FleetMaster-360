import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/data/data_sources/secure_storage.dart';
import '../../core/constants/app_api_end_points.dart';
import '../../core/constants/app_strings.dart';
import '../../core/error/exceptions.dart';
import '../models/responses/get_all_risks/get_all_risks_response.dart';
import '../models/responses/get_assigned_trips/get_assigned_trips_response.dart';
import '../models/responses/get_current_trip/get_current_trip_response.dart';
import '../models/responses/get_precheck_questions_response/get_precheck_questions_response.dart';
import '../models/responses/get_stop_options_response/get_stop_options_response.dart';
import '../models/responses/get_sub_trip_details_response/get_sub_trip_details_response.dart';
import '../models/responses/get_tools_response/get_tools_response.dart';
import '../models/responses/get_trcuk_list/get_truck_collection_response.dart';
import '../models/responses/get_trips_response/get_trips_response.dart';
import '../models/responses/get_truck_faults_response/get_truck_faults_response.dart';
import '../models/responses/get_truck_maintenance_result_response/get_truck_maintenance_result_response.dart';
import '../models/responses/get_user_info_response/get_user_info_response.dart';
import '../models/responses/post_tools_result_response/post_tools_result_response.dart';
import '../models/responses/truck_installation_response/truck_installation_response.dart';
import 'package:http/http.dart' as http;
import '../models/responses/user_login_response/user_login_response.dart';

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

  // Future<GetHealthQuestionResponseModel> getHealthQuestions({
  //   required int userNumber,
  //   required int languageId,
  //   required String truckId,
  //   required int tripId,
  //   String? token,
  // });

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

  // @override
  // Future<GetHealthQuestionResponseModel> getHealthQuestions({
  //   required int userNumber,
  //   required int languageId,
  //   required String truckId,
  //   required int tripId,
  //   String? token,
  // }) async {
  //   final response =
  //       await client.post(Uri.parse(AppEndpoints.getSubTripDetails),
  //           headers: {
  //             'Content-Type': 'application/json',
  //             'Authorization': 'Bearer $token',
  //           },
  //           body: jsonEncode(
  //             {
  //               "userNumber": userNumber,
  //               "truckId": truckId,
  //               "tripId": tripId,
  //               "languageId": languageId,
  //             },
  //           ));
  //
  //   if (response.statusCode == 200) {
  //     Map<String, dynamic> result = jsonDecode(response.body);
  //     GetHealthQuestionResponseModel getHealthQuestionResponseModel =
  //         GetHealthQuestionResponseModel.fromJson(result);
  //     return getHealthQuestionResponseModel;
  //   } else if (response.statusCode == 401) {
  //     await refreshUserToken(languageId);
  //     return getHealthQuestions(
  //       userNumber: userNumber,
  //       languageId: languageId,
  //       truckId: truckId,
  //       tripId: tripId,
  //       token: AppConstants.accessToken,
  //     );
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
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      GetTruckFaultsResponseModel getTruckFaultsResponseModel =
          GetTruckFaultsResponseModel.fromJson(result);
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
    print({
      "userNumber": userNumber,
      "truckId": truckId,
      "tripId": tripId,
      "languageId": languageId,
      "lat": lat,
      "lng": lng,
    });
    print(response.body);
    if (response.statusCode == 200) {
      Map<String, dynamic> result = jsonDecode(response.body);
      GetTruckMaintenanceResultResponseModel
          getTruckMaintenanceResultResponseModel =
          GetTruckMaintenanceResultResponseModel.fromJson(result);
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
  })async
  {
    final response =
    await client.post(Uri.parse(AppEndpoints.getStopOptions),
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
      GetStopOptionsResponseModel
      getStopOptionsResponseModel=
      GetStopOptionsResponseModel.fromJson(result);
      return getStopOptionsResponseModel;
    } else if (response.statusCode == 401) {
      await refreshUserToken(languageId);
      return getStopOptions(
          languageId: languageId,
          token: AppConstants.accessToken,);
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
