import 'dart:io';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/helper/dio_helper.dart';
import 'package:fms/data/data_sources/secure_storage.dart';
import 'package:fms/data/models/answered_take5_questions/answered_take5_questions.dart';
import 'package:fms/data/models/onsite_risk_model/onsite_risk_model.dart';
import 'package:fms/data/models/responses/get_notification_response/get_notification_response.dart';
import 'package:fms/data/models/responses/get_weight_response/get_weight_response.dart';
import 'package:fms/data/models/un_loading_model/un_loading_model.dart';
import '../../core/constants/app_api_end_points.dart';
import '../../core/constants/app_strings.dart';
import '../../core/error/exceptions.dart';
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
import '../models/responses/send_loading_driver_comment_response/send_loading_driver_comment_response.dart';
import '../models/responses/send_start_time_response/send_start_time_response.dart';
import '../models/responses/send_stop_end_time_response/send_stop_end_time_response.dart';
import '../models/responses/send_take5_response/send_take5_response.dart';
import '../models/responses/truck_installation_response/truck_installation_response.dart';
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

  Future<SendLoadingDriverCommentResponse> sendLoadingDriverComment({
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
    required int userNumber,
    required String truckId,
    required String tripId,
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

  Future<SendStopEndTimeResponse> sendStopEndTime({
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

  Future<SendTake5ResponseModel> sendTake5Data(
      {required int userNumber,
      required int languageId,
      required String truckId,
      required String tripId,
      AnsweredTake5QuestionsModel? step1,
      AnsweredTake5QuestionsModel? step2,
      List<OnSiteRiskModel>? onSiteRisks,
      Take5OperationModel? startOperation,
      Take5OperationModel? endOperation,
      required int tripLocationId,
      String? token,
      required int stage});
  Future<bool> sendArrivalData(
      {required String truckId,
      required int userNumber,
      required String parentTrip,
      required String subTrip,
      required double lat,
      required double lng,
      required DateTime dateTime,
      required int languageId,
      required int locationId,
      String? token,
      required bool isAutomatic});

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

  Future<bool> leavePlant({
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
  Future<String> confirmConvertTrip({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  });

  Future<String> updateToken(
      {required int userNumber,
      required String token,
      String? userToken,
      required int languageCode,
      required String truckId});
}

class RemoteDataSourceImpl extends RemoteDataSource {
  RemoteDataSourceImpl();

  ///Done
  @override
  Future<UserLoginResponseModel> loginUser({
    required int userNumber,
    required String password,
    required String? deviceId,
    required bool? isAdmin,
    required int languageId,
  }) async {
    final dio = await DioFactory.getDio();
    final String url =
        isAdmin == true ? AppEndpoints.adminLogin : AppEndpoints.userLogin;
    final Map<String, dynamic> body = {
      "userNumber": userNumber,
      "password": password,
      "languageId": languageId,
      "deviceId": deviceId
    };
    try {
      final response = await dio.post(
        url,
        data: body,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        final result = response.data;
        return UserLoginResponseModel.fromJson(result);
      } else {
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response != null && e.response?.data != null) {
        final data = e.response?.data;
        if (data['message'] != null) {
          throw ServerException(data['message']);
        }
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
  @override
  Future<GetTucksCollectionResponseModel> getTruckCollection({
    required int adminNumber,
    required int languageId,
    String? token,
  }) async {
    final dio = await DioFactory.getDio();
    try {
      final response = await dio.post(
        AppEndpoints.getTruckCollection,
        data: {
          "userNumber": adminNumber,
          "languageId": languageId,
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );

      if (response.statusCode == 200) {
        final result = response.data;
        return GetTucksCollectionResponseModel.fromJson(result);
      } else if (response.statusCode == 401) {
        await refreshUserToken(languageId);
        return getTruckCollection(
          adminNumber: adminNumber,
          languageId: languageId,
          token: AppConstants.accessToken,
        );
      } else {
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return getTruckCollection(
          adminNumber: adminNumber,
          languageId: languageId,
          token: AppConstants.accessToken,
        );
      }

      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }

      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }
  @override
  Future<void> refreshUserToken(int? languageCode) async {
    final dio = await DioFactory.getDio();
    try {
      final response = await dio.post(
        AppEndpoints.refreshTokenAPI,
        data:{
          "accessToken": AppConstants.accessToken,
          "refreshToken": AppConstants.refreshToken
        },
        queryParameters: {"languageId": languageCode.toString()},
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );
      if (response.statusCode == 200) {
        final result = response.data;
        final secureStorage = SecureStorageImpl();
        secureStorage.deleteSecureData('user accessToken');
        secureStorage.writeSecureData(
            'user accessToken', result['data']['accessToken']);
        AppConstants.accessToken =
        await secureStorage.readSecureData('user accessToken');
        AppConstants.refreshToken =
        await secureStorage.readSecureData('user refreshToken');
      } else if (response.statusCode == 401) {
        final result = response.data;
        if (result.isNotEmpty && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      } else {
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        final result = e.response?.data;
        if (result.isNotEmpty && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }

      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }

      throw ServerException(AppStrings.someThingWentWrong.tr());
    }

  }
  ///Done
  @override
  Future<String> getTermsAndConditions({
    required int languageId,
    String? token,
  }) async {
    final dio = await DioFactory.getDio();
    try {
      final response = await dio.get(
        AppEndpoints.getTermsAndConditions,
        queryParameters: {
          "languageId": languageId.toString(),
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      if (response.statusCode == 200) {
        final result = response.data;
        return result['data']['text'];
      } else if (response.statusCode == 401) {
        await refreshUserToken(languageId);
        return getTermsAndConditions(
          languageId: languageId,
          token: AppConstants.accessToken,
        );
      } else {
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return getTermsAndConditions(
          languageId: languageId,
          token: AppConstants.accessToken,
        );
      }

      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
  @override
  Future<bool> acceptTermsAndConditions({
    required String userNumber,
    required int languageId,
    required bool isAdmin,
    String? token,
  }) async {
    final dio = await DioFactory.getDio();

    try {
      final response = await dio.post(
        AppEndpoints.acceptTermsAndConditions,
        queryParameters: {
          "userNumber": userNumber,
          "LanguageId": languageId.toString(),
          "isAdmin": isAdmin.toString(),
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );

      if (response.statusCode == 200) {
        final result = response.data;
        return result['data'];
      } else if (response.statusCode == 401) {
        await refreshUserToken(languageId);
        return acceptTermsAndConditions(
          userNumber: userNumber,
          languageId: languageId,
          token: AppConstants.accessToken,
          isAdmin: isAdmin,
        );
      } else {
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return acceptTermsAndConditions(
          userNumber: userNumber,
          languageId: languageId,
          token: AppConstants.accessToken,
          isAdmin: isAdmin,
        );
      }

      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }

      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
  @override
  Future<InstallTruckResponseModel> installTruck({
    required String userNumber,
    required int languageId,
    required String truckNumber,
    required String truckId,
    required String truckPhoneNumber,
    required String deviceId,
    String? token,
  }) async {
    final dio = await DioFactory.getDio();

    try {
      final response = await dio.post(
        AppEndpoints.installTruck,
        data: {
          "userNumber": userNumber,
          "languageId": languageId,
          "truckNumber": truckNumber,
          "truckId": truckId,
          "deviceId": deviceId,
          "truckPhoneNumber": truckPhoneNumber,
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );

      if (response.statusCode == 200) {
        final result = response.data;
        return InstallTruckResponseModel.fromJson(result);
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
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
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
      }

      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }

      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
  @override
  Future<GetTripsResponseModel> getTrips({
    required String driverNumber,
    required int languageId,
    required String truckId,
    String? token,
  }) async {
    final dio = await DioFactory.getDio();

    try {
      final response = await dio.post(
        AppEndpoints.getTrips,
        data: {
          "userNumber": int.parse(driverNumber),
          "languageId": languageId,
          "truckId": truckId,
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );

      if (response.statusCode == 200) {
        final result = response.data;
        return GetTripsResponseModel.fromJson(result);
      } else if (response.statusCode == 401) {
        await refreshUserToken(languageId);
        return getTrips(
          driverNumber: driverNumber,
          languageId: languageId,
          truckId: truckId,
          token: AppConstants.accessToken,
        );
      } else {
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return getTrips(
          driverNumber: driverNumber,
          languageId: languageId,
          truckId: truckId,
          token: AppConstants.accessToken,
        );
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
  @override
  Future<GetUserInfoResponseModel> getUserInfo({
    required int userNumber,
    required int languageId,
    String? token,
  }) async {
    final dio = await DioFactory.getDio();
    try {
      final response = await dio.post(
        AppEndpoints.getUserInfo,
        data: {
          "userNumber": userNumber,
          "languageId": languageId,
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      if (response.statusCode == 200) {
        final result = response.data;
        return GetUserInfoResponseModel.fromJson(result);
      } else if (response.statusCode == 401) {
        await refreshUserToken(languageId);
        return getUserInfo(
          userNumber: userNumber,
          languageId: languageId,
          token: AppConstants.accessToken,
        );
      } else {
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return getUserInfo(
          userNumber: userNumber,
          languageId: languageId,
          token: AppConstants.accessToken,
        );
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
  @override
  Future<GetSubTripDetailsResponseModel> getSubTripDetails({
    required String userNumber,
    required int languageId,
    required String truckId,
    required int tripId,
    String? token,
  }) async {
    final dio = await DioFactory.getDio();
    final data = {
      "userNumber": int.parse(userNumber),
      "truckId": truckId,
      "tripId": tripId.toString(),
      "languageId": languageId,
    };
    try {
      final response = await dio.post(
        AppEndpoints.getSubTripDetails,
        data: data,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );

      if (response.statusCode == 200) {
        final result = response.data;
        return GetSubTripDetailsResponseModel.fromJson(result);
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
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return getSubTripDetails(
          userNumber: userNumber,
          languageId: languageId,
          truckId: truckId,
          tripId: tripId,
          token: AppConstants.accessToken,
        );
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
  @override
  Future<GetToolsResponseModel> getTools({
    required int userNumber,
    required int languageId,
    required String truckId,
    required int tripId,
    String? token,
  }) async {
    final dio = await DioFactory.getDio();
    final data = {
      "userNumber": userNumber,
      "truckId": truckId,
      "tripId": tripId.toString(),
      "languageId": languageId,
    };
    try {
      final response = await dio.post(
        AppEndpoints.getTools,
        data:data,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );

      if (response.statusCode == 200) {
        final result = response.data;
        return GetToolsResponseModel.fromJson(result);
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
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return getTools(
          userNumber: userNumber,
          languageId: languageId,
          truckId: truckId,
          tripId: tripId,
          token: AppConstants.accessToken,
        );
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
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
    final dio = await DioFactory.getDio();
    final data =  {
      "userNumber": userNumber,
      "truckId": truckId,
      "tripId": tripId,
      "languageId": languageId,
      "questionIds": questionIds,
      "lat": lat,
      "lng": lng,
      "category": category,
      "date": date.toIso8601String(),
    };
    try {
      final response = await dio.post(
        AppEndpoints.postToolsResult,
        data:  data ,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );

      if (response.statusCode == 200) {
        final result = response.data;
        return PostToolsResultResponseModel.fromJson(result);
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
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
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
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
  @override
  Future<GetPreCheckQuestionsResponseModel> getPreCheckQuestions({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  }) async {
    final dio = await DioFactory.getDio();
    final data = {
      "userNumber": userNumber,
      "truckId": truckId,
      "tripId": tripId,
      "languageId": languageId,
    };
    try {
      final response = await dio.post(
        AppEndpoints.getPreCheckQuestions,
        data: data ,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );

      if (response.statusCode == 200) {
        final result = response.data;
        return GetPreCheckQuestionsResponseModel.fromJson(result);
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
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return getPreCheckQuestions(
          userNumber: userNumber,
          languageId: languageId,
          truckId: truckId,
          tripId: tripId,
          token: AppConstants.accessToken,
        );
      }

      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }

      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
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
    final dio = await DioFactory.getDio();
    final data = {
      "userNumber": userNumber,
      "truckId": truckId,
      "tripId": tripId,
      "languageId": languageId,
      "questionIds": questionIds,
      "lat": lat,
      "lng": lng,
      "category": category,
      "date": date.toIso8601String(),
    };
    try {
      final response = await dio.post(
        AppEndpoints.postToolsResult,
        data:data,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );

      if (response.statusCode == 200) {
        final result = response.data;
        return PostToolsResultResponseModel.fromJson(result);
      } else if (response.statusCode == 401) {
        await refreshUserToken(languageId);
        return postPreCheckResult(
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
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return postPreCheckResult(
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
      }

      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }

      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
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
    final dio = await DioFactory.getDio();
    try {
      final response = await dio.post(
        AppEndpoints.getMalFunctions,
        data: {
          "userNumber": userNumber,
          "truckId": truckId,
          "tripId": tripId,
          "languageId": languageId,
          "lat": lat,
          "lng": lng,
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );

      if (response.statusCode == 200) {
        final result = response.data;
        return GetTruckFaultsResponseModel.fromJson(result);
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
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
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
      }

      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }

      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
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
    final dio = await DioFactory.getDio();
    try {
      final response = await dio.post(
        AppEndpoints.getTruckMaintenanceResult,
        data: {
          "userNumber": userNumber,
          "truckId": truckId,
          "tripId": tripId,
          "languageId": languageId,
          "lat": lat,
          "lng": lng,
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      if (response.statusCode == 200) {
        final result = response.data;
        return GetTruckMaintenanceResultResponseModel.fromJson(result);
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
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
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
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
  @override
  Future<SendLoadingDriverCommentResponse> sendLoadingDriverComment({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    required String loadingDriverComment,
    String? token,
  }) async {
    final dio = await DioFactory.getDio();

    try {
      final response = await dio.post(
        AppEndpoints.sendLoadingDriverComment,
        data: {
          "userNumber": userNumber,
          "truckId": truckId,
          "tripId": tripId,
          "languageId": languageId,
          "lat": lat,
          "lng": lng,
          "loadingDriverComment": loadingDriverComment,
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );

      if (response.statusCode == 200) {
        final result = response.data;
        return SendLoadingDriverCommentResponse.fromJson(result);
      } else if (response.statusCode == 401) {
        await refreshUserToken(languageId);
        return sendLoadingDriverComment(
          userNumber: userNumber,
          languageId: languageId,
          truckId: truckId,
          tripId: tripId,
          lat: lat,
          lng: lng,
          loadingDriverComment: loadingDriverComment,
          token: AppConstants.accessToken,
        );
      } else {
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return sendLoadingDriverComment(
          userNumber: userNumber,
          languageId: languageId,
          truckId: truckId,
          tripId: tripId,
          lat: lat,
          lng: lng,
          loadingDriverComment: loadingDriverComment,
          token: AppConstants.accessToken,
        );
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }

      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
  @override
  Future<GetStopOptionsResponseModel> getStopOptions({
    required int languageId,
    String? token,
    required int userNumber,
    required String truckId,
    required String tripId,
  }) async {
    final dio = await DioFactory.getDio();
    final requestData = {
      "userNumber": userNumber,
      "truckId": truckId,
      "tripId": tripId,
      "languageId": languageId,
    };
    try {
      final response = await dio.post(
        AppEndpoints.getStopOptions,
        data: requestData,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      if (response.statusCode == 200) {
        return GetStopOptionsResponseModel.fromJson(response.data);
      } else if (response.statusCode == 401) {
        await refreshUserToken(languageId);
        return getStopOptions(
          languageId: languageId,
          token: AppConstants.accessToken,
          userNumber: userNumber,
          truckId: truckId,
          tripId: tripId,
        );
      } else {
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return getStopOptions(
          languageId: languageId,
          token: AppConstants.accessToken,
          userNumber: userNumber,
          truckId: truckId,
          tripId: tripId,
        );
      }

      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }

      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
  @override
  Future<GetFuelDataResponse> getFuelData({
    required int userNumber,
    required int languageId,
    String? token,
  }) async {
    final dio = await DioFactory.getDio();
    final requestData = {
      "languageId": languageId,
      "userNumber": userNumber,
    };
    try {
      final response = await dio.post(
        AppEndpoints.getFuelData,
        data: requestData,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      if (response.statusCode == 200) {
        return GetFuelDataResponse.fromJson(response.data);
      } else if (response.statusCode == 401) {
        await refreshUserToken(languageId);
        return getFuelData(
          languageId: languageId,
          token: AppConstants.accessToken,
          userNumber: userNumber,
        );
      } else {
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return getFuelData(
          languageId: languageId,
          token: AppConstants.accessToken,
          userNumber: userNumber,
        );
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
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
    final dio = await DioFactory.getDio();
    List<MultipartFile> kilometerFiles = [];
    for (var file in numberOfKilometersImages) {
      kilometerFiles.add(await MultipartFile.fromFile(file.path,
          filename: file.path.split('/').last));
    }
    List<MultipartFile> imageFiles = [];
    for (var file in images) {
      imageFiles.add(await MultipartFile.fromFile(file.path,
          filename: file.path.split('/').last));
    }

    final formData = FormData.fromMap({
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
      'lng': lng.toString(),
      'numberOfKilometersImages': kilometerFiles,
      'images': imageFiles,
    });

    try {
      final response = await dio.post(
        AppEndpoints.sendFuelData,
        data: formData,
        options: Options(
          headers: {
            if (token != null) 'Authorization': 'Bearer $token',
            // Content-Type هنا يتعين تلقائياً إلى multipart/form-data
          },
        ),
      );

      if (response.statusCode == 200) {
        return SendFuelDataResponse.fromJson(response.data);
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
          numberOfKilometersImages: numberOfKilometersImages,
        );
      } else {
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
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
          numberOfKilometersImages: numberOfKilometersImages,
        );
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
  @override
  Future<SendStartTimeResponse> sendStopStartTime({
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
    required DateTime? startTime,
  }) async {
    final dio = await DioFactory.getDio();
    final data = {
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
      "startTime": startTime?.toIso8601String(),
    };

    try {
      final response = await dio.post(
        AppEndpoints.sendStartMaintenance,
        data: data,
        options: Options(
          headers: {
            if (token != null) 'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        return SendStartTimeResponse.fromJson(response.data);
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
          startTime: startTime,
        );
      } else {
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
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
          startTime: startTime,
        );
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
  @override
  Future<SendStopEndTimeResponse> sendStopEndTime({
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
    final dio = await DioFactory.getDio();

    final data = {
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
      "responsibleOption": responsibleOption,
    };

    try {
      final response = await dio.post(
        AppEndpoints.sendEndMaintenance,
        data: data,
        options: Options(
          headers: {
            if (token != null) 'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        return SendStopEndTimeResponse.fromJson(response.data);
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
          type: type,
        );
      } else {
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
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
          type: type,
        );
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
  @override
  Future<GetMaintenanceDataResponse> getMaintenanceData({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  }) async {
    final dio = await DioFactory.getDio();

    final data = {
      "languageId": languageId,
    };

    try {
      final response = await dio.post(
        AppEndpoints.getMaintenanceData,
        data: data,
        options: Options(
          headers: {
            if (token != null) 'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        return GetMaintenanceDataResponse.fromJson(response.data);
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
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return getMaintenanceData(
          languageId: languageId,
          token: AppConstants.accessToken,
          userNumber: userNumber,
          truckId: truckId,
          tripId: tripId,
        );
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
  @override
  Future<GetTake5ResponseModel> getTake5Data({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required int tripLocationId,
    String? token,
  }) async {
    final dio = await DioFactory.getDio();
    final data = {
      "languageId": languageId,
      "userNumber": userNumber,
      "truckId": truckId,
      "tripId": tripId,
      "tripLocationId": tripLocationId,
    };
    try {
      final response = await dio.post(
        AppEndpoints.getTake5Data,
        data: data,
        options: Options(
          headers: {
            if (token != null) 'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        return GetTake5ResponseModel.fromJson(response.data);
      } else if (response.statusCode == 401) {
        await refreshUserToken(languageId);
        return getTake5Data(
          languageId: languageId,
          token: AppConstants.accessToken,
          userNumber: userNumber,
          truckId: truckId,
          tripId: tripId,
          tripLocationId: tripLocationId,
        );
      } else {
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return getTake5Data(
          languageId: languageId,
          token: AppConstants.accessToken,
          userNumber: userNumber,
          truckId: truckId,
          tripId: tripId,
          tripLocationId: tripLocationId,
        );
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
  @override
  Future<SendTake5ResponseModel> sendTake5Data({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    AnsweredTake5QuestionsModel? step1,
    AnsweredTake5QuestionsModel? step2,
    List<OnSiteRiskModel>? onSiteRisks,
    Take5OperationModel? startOperation,
    Take5OperationModel? endOperation,
    required int tripLocationId,
    String? token,
    required int stage,
  }) async {
    final dio = await DioFactory.getDio();

    final data = {
      "languageId": languageId,
      "userNumber": userNumber,
      "truckId": truckId,
      "tripId": tripId,
      "tripLocationId": tripLocationId,
      "step1": step1?.toJson(),
      "step2": step2?.toJson(),
      "onSiteRisks": onSiteRisks?.map((risk) => risk.toJson()).toList(),
      "startOperation": startOperation?.toJson(),
      "endOperation": endOperation?.toJson(),
      "stage": stage,
    };

    try {
      final response = await dio.post(
        AppEndpoints.sendTake5Data,
        data: data,
        options: Options(
          headers: {
            if (token != null) 'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        return SendTake5ResponseModel.fromJson(response.data);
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
          stage: stage,
          startOperation: startOperation,
          endOperation: endOperation,
          onSiteRisks: onSiteRisks,
        );
      } else {
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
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
          stage: stage,
          startOperation: startOperation,
          endOperation: endOperation,
          onSiteRisks: onSiteRisks,
        );
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
  @override
  Future<bool> sendArrivalData({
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
    required bool isAutomatic,
  }) async {
    final dio = await DioFactory.getDio();

    final data = {
      "userNumber": userNumber,
      "truckId": truckId,
      "parentTrip": parentTrip,
      "subTrip": subTrip,
      "lat": lat,
      "lng": lng,
      "locationId": locationId,
      "dateTime": dateTime.toIso8601String(),
      "languageId": languageId,
      "isAutomatic": isAutomatic,
    };

    try {
      final response = await dio.post(
        AppEndpoints.sendArrivalData,
        data: data,
        options: Options(
          headers: {
            if (token != null) 'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        final result = response.data;
        return result['data']['isConverted'] ?? false;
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
          dateTime: dateTime,
          isAutomatic: isAutomatic,
        );
      } else {
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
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
          dateTime: dateTime,
          isAutomatic: isAutomatic,
        );
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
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
    final dio = await DioFactory.getDio();

    final data = {
      "userNumber": userNumber,
      "truckId": truckId,
      "parentTrip": parentTrip,
      "lat": lat,
      "lng": lng,
      "dateTime": dateTime.toIso8601String(),
      "languageId": languageId,
    };

    try {
      final response = await dio.post(
        AppEndpoints.sendMaintenanceStartTime,
        data: data,
        options: Options(
          headers: {
            if (token != null) 'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        final result = response.data;
        return result['message'] ?? '';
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
          dateTime: dateTime,
        );
      } else {
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return sendMaintenanceStartTime(
          languageId: languageId,
          token: AppConstants.accessToken,
          truckId: truckId,
          userNumber: userNumber,
          lat: lat,
          lng: lng,
          parentTrip: parentTrip,
          dateTime: dateTime,
        );
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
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
    final dio = await DioFactory.getDio();

    final data = {
      "userNumber": userNumber,
      "truckId": truckId,
      "parentTrip": parentTrip,
      "lat": lat,
      "lng": lng,
      "dateTime": dateTime.toIso8601String(),
      "languageId": languageId,
    };

    try {
      final response = await dio.post(
        AppEndpoints.sendMaintenanceEndTime,
        data: data,
        options: Options(
          headers: {
            if (token != null) 'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        final result = response.data;
        return result['message'] ?? '';
      } else if (response.statusCode == 401) {
        await refreshUserToken(languageId);
        return sendMaintenanceEndTime(
          languageId: languageId,
          token: AppConstants.accessToken,
          truckId: truckId,
          userNumber: userNumber,
          lat: lat,
          lng: lng,
          parentTrip: parentTrip,
          dateTime: dateTime,
        );
      } else {
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return sendMaintenanceEndTime(
          languageId: languageId,
          token: AppConstants.accessToken,
          truckId: truckId,
          userNumber: userNumber,
          lat: lat,
          lng: lng,
          parentTrip: parentTrip,
          dateTime: dateTime,
        );
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
  @override
  Future<GetSubTripStartResponse> startSubTip({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  }) async {
    final dio = await DioFactory.getDio();

    final data = {
      "userNumber": userNumber,
      "truckId": truckId,
      "tripId": tripId,
      "languageId": languageId,
    };

    try {
      final response = await dio.post(
        AppEndpoints.startTrip,
        data: data,
        options: Options(
          headers: {
            if (token != null) 'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        final result = response.data;
        return GetSubTripStartResponse.fromJson(result);
      } else if (response.statusCode == 401) {
        await refreshUserToken(languageId);
        return startSubTip(
          languageId: languageId,
          token: AppConstants.accessToken,
          truckId: truckId,
          userNumber: userNumber,
          tripId: tripId,
        );
      } else {
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return startSubTip(
          languageId: languageId,
          token: AppConstants.accessToken,
          truckId: truckId,
          userNumber: userNumber,
          tripId: tripId,
        );
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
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
    final dio = await DioFactory.getDio();

    final data = {
      "userNumber": userNumber,
      "truckId": truckId,
      "tripId": tripId,
      "languageId": languageId,
      "questionIds": questionIds,
      "lat": lat,
      "lng": lng,
      "category": category,
      "date": date.toIso8601String(),
    };
    try {
      final response = await dio.post(
        AppEndpoints.postToolsResult,
        data: data,
        options: Options(
          headers: {
            if (token != null) 'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        final result = response.data;
        return PostToolsResultResponseModel.fromJson(result);
      } else if (response.statusCode == 401) {
        await refreshUserToken(languageId);
        return postHealthResult(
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
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return postHealthResult(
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
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  ///Done
  @override
  Future<bool> leavePlant({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    required DateTime date,
    String? token,
  }) async {
    final dio = await DioFactory.getDio();
    final data = {
      "userNumber": userNumber,
      "truckId": truckId,
      "tripId": tripId,
      "languageId": languageId,
      "lat": lat,
      "lng": lng,
      "date": date.toIso8601String(),
    };
    try {
      final response = await dio.post(
        AppEndpoints.leavePlant,
        data: data,
        options: Options(
          headers: {
            if (token != null) 'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        final result = response.data;
        return result['data']['isConverted'];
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
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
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
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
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
    final dio = await DioFactory.getDio();
    final data = {
      "userNumber": userNumber,
      "truckId": truckId,
      "tripId": tripId,
      "languageId": languageId,
    };
    try {
      final response = await dio.post(
        AppEndpoints.getWeightInfo,
        data: data,
        options: Options(
          headers: {
            if (token != null) 'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        final result = response.data;
        return GetWeightResponseModel.fromJson(result);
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
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return getWeightInfo(
          userNumber: userNumber,
          languageId: languageId,
          truckId: truckId,
          tripId: tripId,
          token: AppConstants.accessToken,
        );
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  @override
  Future<String> logoutTruck({
    required int userNumber,
    required int languageId,
    required TruckModel? installedTruck,
    String? token,
  }) async {
    final dio = await DioFactory.getDio();
    final data = {
      "userNumber": userNumber,
      "installedTruck": installedTruck,
      "languageId": languageId,
    };

    try {
      final response = await dio.post(
        AppEndpoints.getWeightInfo,
        data: data,
        options: Options(
          headers: {
            if (token != null) 'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );
      if (response.statusCode == 200) {
        final result = response.data;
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
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return logoutTruck(
          userNumber: userNumber,
          languageId: languageId,
          installedTruck: installedTruck,
          token: AppConstants.accessToken,
        );
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  @override
  Future<GetNotificationResponseModel> getNotification({
    required int userNumber,
    required int languageId,
    required String truckId,
    String? token,
  }) async {
    final dio = await DioFactory.getDio();
    final data = {
      "userNumber": userNumber,
      "truckId": truckId,
      "languageId": languageId,
    };
    try {
      final response = await dio.post(
        AppEndpoints.showTenNotifications,
        data: data,
        options: Options(
          headers: {
            if (token != null) 'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );
      if (response.statusCode == 200) {
        final result = response.data;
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
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return getNotification(
          userNumber: userNumber,
          languageId: languageId,
          truckId: truckId,
          token: AppConstants.accessToken,
        );
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  @override
  Future<String> confirmConvertTrip({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  }) async {
    final dio = await DioFactory.getDio();
    final data = {
      "userNumber": userNumber,
      "truckId": truckId,
      "tripId": tripId,
      "languageId": languageId,
    };

    try {
      final response = await dio.post(
        AppEndpoints.confirmConvertTrip,
        data: data,
        options: Options(
          headers: {
            if (token != null) 'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );
      if (response.statusCode == 200) {
        final result = response.data;
        return result['message'];
      } else if (response.statusCode == 401) {
        await refreshUserToken(languageId);
        return confirmConvertTrip(
          userNumber: userNumber,
          languageId: languageId,
          truckId: truckId,
          tripId: tripId,
          token: AppConstants.accessToken,
        );
      } else {
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageId);
        return confirmConvertTrip(
          userNumber: userNumber,
          languageId: languageId,
          truckId: truckId,
          tripId: tripId,
          token: AppConstants.accessToken,
        );
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }

  @override
  Future<String> updateToken({
    required int userNumber,
    String? token,
    String? userToken,
    required int languageCode,
    required String truckId,
  }) async {
    final dio = await DioFactory.getDio();
    final data = {
      "userNumber": userNumber.toString(),
      "newToken": token,
      "languageId": languageCode.toString()
    };

    try {
      final response = await dio.post(
        AppEndpoints.mobileToken,
        queryParameters: data,
        options: Options(
          headers: {
            if (token != null) 'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );
      if (response.statusCode == 200) {
        final result = response.data;
        return result['message'];
      } else if (response.statusCode == 401) {
        await refreshUserToken(languageCode);
        return updateToken(
            userNumber: userNumber,
            token: token,
            userToken: AppConstants.accessToken,
            languageCode: languageCode,
            truckId: truckId);
      } else {
        final result = response.data;
        if (result != null && result['message'] != null) {
          throw ServerException(result['message']);
        } else {
          throw ServerException(AppStrings.someThingWentWrong.tr());
        }
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await refreshUserToken(languageCode);
        return updateToken(
            userNumber: userNumber,
            token: token,
            userToken: AppConstants.accessToken,
            languageCode: languageCode,
            truckId: truckId);
      }
      final responseData = e.response?.data;
      if (responseData != null && responseData['message'] != null) {
        throw ServerException(responseData['message']);
      }
      throw ServerException(AppStrings.someThingWentWrong.tr());
    }
  }
}
