import 'dart:convert';
import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/data/models/answered_take5_questions/answered_take5_questions.dart';
import 'package:fms/data/models/location_model/location_model.dart';
import 'package:fms/data/models/onsite_risk_model/onsite_risk_model.dart';
import 'package:fms/data/models/responses/get_notification_response/get_notification_response.dart';
import 'package:fms/data/models/responses/send_stop_end_time_response/send_stop_end_time_response.dart';
import 'package:fms/data/models/un_loading_model/un_loading_model.dart';
import '../../core/constants/app_strings.dart';
import '../../core/error/exceptions.dart';
import '../../core/error/failure.dart';
import '../data_sources/local_data_source.dart';
import '../data_sources/remote_data_source.dart';
import '../data_sources/secure_storage.dart';
import '../models/responses/get_all_risks/get_all_risks_response.dart';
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
import '../models/responses/get_weight_response/get_weight_response.dart';
import '../models/responses/post_tools_result_response/post_tools_result_response.dart';
import '../models/responses/send_fuel_data_response/send_fuel_data_response.dart';
import '../models/responses/send_loading_driver_comment_response/send_loading_driver_comment_response.dart';
import '../models/responses/send_start_time_response/send_start_time_response.dart';
import '../models/responses/send_take5_response/send_take5_response.dart';
import '../models/responses/truck_installation_response/truck_installation_response.dart';
import '../models/truck_model/truck_model.dart';
import '../services/network/network.dart';

abstract class AppRepository {
  Future<Either<Failure, GetTucksCollectionResponseModel>> getTruckCollection({
    required int adminNumber,
    required int languageId,
    String? token,
  });
  Future<Either<Failure, String>> getTermsAndConditions({
    required int languageId,
    String? token,
  });

  Future<Either<Failure, bool>> acceptTermsAndConditions({
    required String userNumber,
    required int languageId,
    required bool isAdmin,
    String? token,
  });

  Future<Either<Failure, InstallTruckResponseModel>> installTruck(
      {required String userNumber,
      required int languageId,
      required String truckNumber,
      required String truckId,
      required String truckPhoneNumber,
      String? token,
      required String deviceId});

  Future<Either<Failure, GetTripsResponseModel>> getTrips({
    required String driverNumber,
    required int languageId,
    required String truckId,
    String? token,
  });

  Future<Either<Failure, GetSubTripDetailsResponseModel>> getSubTripDetails({
    required String userNumber,
    required int languageId,
    required String truckId,
    required int tripId,
    String? token,
  });

  Future<Either<Failure, GetSubTripStartResponse>> startSubTip({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  });

  Future<Either<Failure, GetToolsResponseModel>> getTools({
    required int userNumber,
    required int languageId,
    required String truckId,
    required int tripId,
    String? token,
  });

  Future<Either<Failure, PostToolsResultResponseModel>> postToolsResult({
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

  Future<Either<Failure, GetPreCheckQuestionsResponseModel>>
      getPreCheckQuestions({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  });

  Future<Either<Failure, PostToolsResultResponseModel>> postPreCheckResult({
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

  Future<Either<Failure, GetTruckFaultsResponseModel>> getTruckFaults({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    String? token,
  });

  Future<Either<Failure, GetTruckMaintenanceResultResponseModel>>
      getTruckMaintenanceResult({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    String? token,
  });

  Future<Either<Failure, SendLoadingDriverCommentResponse>>
      sendLoadingDriverComment({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    required String loadingDriverComment,
    String? token,
  });

  Future<Either<Failure, GetStopOptionsResponseModel>> getStopOptions({
    required int languageId,
    String? token,
    required int userNumber,
    required String truckId,
    required String tripId,
  });

  Future<Either<Failure, GetFuelDataResponse>> getFuelData({
    required int userNumber,
    required int languageId,
    String? token,
  });

  Future<Either<Failure, SendFuelDataResponse>> sendFuelData({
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

  Future<Either<Failure, SendStartTimeResponse>> sendStopStartTime(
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
      String? token,
      required String responsibleOption,
      required DateTime? startTime});

  Future<Either<Failure, SendStopEndTimeResponse>> sendStopEndTime({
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

  Future<Either<Failure, GetMaintenanceDataResponse>> getMaintenanceData({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  });

  Future<Either<Failure, GetTake5ResponseModel>> getTake5Data({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required int tripLocationId,
    String? token,
  });

  Future<Either<Failure, String>> saveTake5Step1StartTime({DateTime? start});

  Future<Either<Failure, String>> saveTake5Step1Answers(
      {AnsweredTake5QuestionsModel? answeredTake5QuestionsModel});

  Future<Either<Failure, String>> saveTake5OnSiteRisks(
      {List<OnSiteRiskModel>? onSiteRisks});

  Future<Either<Failure, String>> saveTake5EndOperation(
      {Take5OperationModel? take5EndOperationModel});

  Future<Either<Failure, String>> saveTake5StartOperation(
      {Take5OperationModel? take5StartOperationModel});

  Future<Either<Failure, String>> saveTake5Step2StartTime(
      {DateTime? start,
      int? hours,
      int? minutes,
      int? seconds,
      double? finalQuantity});

  Future<Either<Failure, String>> saveTake5Step2Answers(
      {AnsweredTake5QuestionsModel? answeredTake5QuestionsModel});

  Future<Either<Failure, SendTake5ResponseModel>> sendTake5Data(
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

  Future<Either<Failure, String>> saveSelectedLocation(
      {LocationModel? selectedLocation});

  Future<Either<Failure, bool>> sendArrivalData({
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
    required bool isAutomatic
  });
  Future<Either<Failure, String>> clearUserData();

  Future<Either<Failure, String>> sendMaintenanceStartTime({
    required String truckId,
    required int userNumber,
    required String parentTrip,
    required double lat,
    required double lng,
    required DateTime dateTime,
    required int languageId,
    String? token,
  });

  Future<Either<Failure, String>> sendMaintenanceEndTime({
    required String truckId,
    required int userNumber,
    required String parentTrip,
    required double lat,
    required double lng,
    required DateTime dateTime,
    required int languageId,
    String? token,
  });

  Future<Either<Failure, PostToolsResultResponseModel>> postHealthResult({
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

  Future<Either<Failure, bool>> leavePlant({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    required DateTime date,
    String? token,
  });

  Future<Either<Failure, GetWeightResponseModel>> getWeightInfo({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  });

  Future<Either<Failure, String>> logoutTruck({
    required int userNumber,
    required int languageId,
    required TruckModel? installedTruck,
    String? token,
  });

  Future<Either<Failure, GetNotificationResponseModel>> getNotification({
    required int userNumber,
    required int languageId,
    required String truckId,
    String? token,
  });

  Future<Either<Failure, String>> confirmConvertTrip({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  });
}

class AppRepositoryImpl extends AppRepository {
  final LocalDataSource localDataSource;
  final RemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  final SecureStorage secureStorage;
  AppRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
    required this.secureStorage,
  });

  @override
  Future<Either<Failure, GetTucksCollectionResponseModel>> getTruckCollection({
    required int adminNumber,
    required int languageId,
    String? token,
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      GetTucksCollectionResponseModel result = await remoteDataSource
          .getTruckCollection(adminNumber: adminNumber, languageId: languageId,token: token);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, String>> getTermsAndConditions({
    required int languageId,
    String? token,
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      String result = await remoteDataSource.getTermsAndConditions(
          languageId: languageId, token: token);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, bool>> acceptTermsAndConditions({
    required String userNumber,
    required int languageId,
    required bool isAdmin,
    String? token,
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      bool result = await remoteDataSource.acceptTermsAndConditions(
          languageId: languageId,
          token: token,
          userNumber: userNumber,
          isAdmin: isAdmin);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, InstallTruckResponseModel>> installTruck(
      {required String userNumber,
      required int languageId,
      required String truckNumber,
      required String truckId,
      required String truckPhoneNumber,
      String? token,
      required String deviceId}) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      InstallTruckResponseModel result = await remoteDataSource.installTruck(
          languageId: languageId,
          token: token,
          userNumber: userNumber,
          truckNumber: truckNumber,
          truckId: truckId,
          truckPhoneNumber: truckPhoneNumber,
          deviceId: deviceId);
      secureStorage.writeSecureData(
          'installed truck', jsonEncode(result.data.toJson()));
      secureStorage.deleteSecureData('user Number');
      secureStorage.deleteSecureData('user accessToken');
      secureStorage.deleteSecureData('user refreshToken');
      secureStorage.deleteSecureData('terms and conditions flag');
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, GetTripsResponseModel>> getTrips({
    required String driverNumber,
    required int languageId,
    required String truckId,
    String? token,
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      GetTripsResponseModel result = await remoteDataSource.getTrips(
          languageId: languageId,
          token: token,
          driverNumber: driverNumber,
          truckId: truckId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, GetSubTripDetailsResponseModel>> getSubTripDetails({
    required String userNumber,
    required int languageId,
    required String truckId,
    required int tripId,
    String? token,
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      GetSubTripDetailsResponseModel result =
          await remoteDataSource.getSubTripDetails(
              languageId: languageId,
              token: token,
              truckId: truckId,
              userNumber: userNumber,
              tripId: tripId);
      secureStorage.writeSecureData(
          'current sub trip', jsonEncode(result.data?.toJson()));
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, GetToolsResponseModel>> getTools({
    required int userNumber,
    required int languageId,
    required String truckId,
    required int tripId,
    String? token,
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      GetToolsResponseModel result = await remoteDataSource.getTools(
          languageId: languageId,
          token: token,
          truckId: truckId,
          userNumber: userNumber,
          tripId: tripId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, PostToolsResultResponseModel>> postToolsResult({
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
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      PostToolsResultResponseModel result =
          await remoteDataSource.postToolsResult(
              languageId: languageId,
              token: token,
              truckId: truckId,
              userNumber: userNumber,
              questionIds: questionIds,
              lat: lat,
              lng: lng,
              category: category,
              date: date,
              tripId: tripId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, GetPreCheckQuestionsResponseModel>>
      getPreCheckQuestions({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      GetPreCheckQuestionsResponseModel result =
          await remoteDataSource.getPreCheckQuestions(
              languageId: languageId,
              token: token,
              truckId: truckId,
              userNumber: userNumber,
              tripId: tripId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, PostToolsResultResponseModel>> postPreCheckResult({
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
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      PostToolsResultResponseModel result =
          await remoteDataSource.postPreCheckResult(
              languageId: languageId,
              token: token,
              truckId: truckId,
              userNumber: userNumber,
              questionIds: questionIds,
              lat: lat,
              lng: lng,
              category: category,
              date: date,
              tripId: tripId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, GetTruckFaultsResponseModel>> getTruckFaults({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    String? token,
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      GetTruckFaultsResponseModel result =
          await remoteDataSource.getTruckFaults(
              languageId: languageId,
              token: token,
              truckId: truckId,
              userNumber: userNumber,
              lat: lat,
              lng: lng,
              tripId: tripId);
        secureStorage.writeSecureData(
            'maintenance start time', result.data.startTime?.toIso8601String());
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, GetTruckMaintenanceResultResponseModel>>
      getTruckMaintenanceResult({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    String? token,
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      GetTruckMaintenanceResultResponseModel result =
          await remoteDataSource.getTruckMaintenanceResult(
              languageId: languageId,
              token: token,
              truckId: truckId,
              userNumber: userNumber,
              lat: lat,
              lng: lng,
              tripId: tripId);
      if (result.message == AppStrings.theMaintenanceHasBeenCompleted.tr() ||
          result.message == AppStrings.theTruckHasBeenReplaced.tr()) {
        secureStorage.deleteSecureData('maintenance start time');
        AppConstants.maintenanceStartDateTime = null;
      }
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, SendLoadingDriverCommentResponse>>
      sendLoadingDriverComment({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    required String loadingDriverComment,
    String? token,
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      SendLoadingDriverCommentResponse result =
          await remoteDataSource.sendLoadingDriverComment(
              languageId: languageId,
              token: token,
              truckId: truckId,
              userNumber: userNumber,
              lat: lat,
              lng: lng,
              tripId: tripId,
              loadingDriverComment: loadingDriverComment);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, GetStopOptionsResponseModel>> getStopOptions({
    required int languageId,
    String? token,
    required int userNumber,
    required String truckId,
    required String tripId,
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      GetStopOptionsResponseModel result =
          await remoteDataSource.getStopOptions(
        languageId: languageId,
        token: token,
        userNumber: userNumber,
        truckId: truckId,
        tripId: tripId,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, GetFuelDataResponse>> getFuelData({
    required int userNumber,
    required int languageId,
    String? token,
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      GetFuelDataResponse result = await remoteDataSource.getFuelData(
        languageId: languageId,
        token: token,
        userNumber: userNumber,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, SendFuelDataResponse>> sendFuelData({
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
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      SendFuelDataResponse result = await remoteDataSource.sendFuelData(
          languageId: languageId,
          token: token,
          userNumber: userNumber,
          gasStationId: gasStationId,
          numberOfKilometers: numberOfKilometers,
          doubleFuelQuantityInnLiters: doubleFuelQuantityInnLiters,
          fuelCost: fuelCost,
          cashPaymentMethodId: cashPaymentMethodId,
          driverComment: driverComment,
          images: images,
          lat: lat,
          lng: lng,
          truckId: truckId,
          tripId: tripId,
          numberOfKilometersImages: numberOfKilometersImages);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, SendStartTimeResponse>> sendStopStartTime(
      {required int userNumber,
      required int languageId,
      required String causeOfFailure,
      required String wayOfDeal,
      required String driverComment,
      required double lat,
      required double lng,
      required String truckId,
      required String type,
      required String tripId,
      required String responsibleOption,
      String? token,
      required DateTime? startTime}) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      SendStartTimeResponse result = await remoteDataSource.sendStopStartTime(
          languageId: languageId,
          token: token,
          userNumber: userNumber,
          driverComment: driverComment,
          lat: lat,
          lng: lng,
          truckId: truckId,
          tripId: tripId,
          causeOfFailure: causeOfFailure,
          wayOfDeal: wayOfDeal,
          responsibleOption: responsibleOption,
          type: type,
          startTime: startTime);
      if (result.data != null) {
        localDataSource.cacheStopStartTime(result.data!);
      }
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, SendStopEndTimeResponse>> sendStopEndTime({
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
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      SendStopEndTimeResponse result = await remoteDataSource.sendStopEndTime(
          languageId: languageId,
          token: token,
          userNumber: userNumber,
          driverComment: driverComment,
          lat: lat,
          lng: lng,
          truckId: truckId,
          tripId: tripId,
          causeOfFailure: causeOfFailure,
          wayOfDeal: wayOfDeal,
          responsibleOption: responsibleOption,
          type: type);
      if (result.data?.maintenanceFeedback != AppStrings.inMaintenance.tr()||
          type == "Ban") {
        localDataSource.clearCollection();
        AppConstants.stopModel = null;
      }
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, GetMaintenanceDataResponse>> getMaintenanceData({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      GetMaintenanceDataResponse result =
          await remoteDataSource.getMaintenanceData(
        languageId: languageId,
        token: token,
        userNumber: userNumber,
        truckId: truckId,
        tripId: tripId,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, GetTake5ResponseModel>> getTake5Data({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required int tripLocationId,
    String? token,
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      GetTake5ResponseModel result = await remoteDataSource.getTake5Data(
        languageId: languageId,
        token: token,
        userNumber: userNumber,
        truckId: truckId,
        tripLocationId: tripLocationId,
        tripId: tripId,
      );
      localDataSource.cacheTake5MasterData(result.data);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, String>> saveTake5Step1StartTime(
      {DateTime? start}) async {
    try {
      localDataSource.cacheTake5Step1StartDateTime(start);
      return Right("done");
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, String>> saveTake5Step1Answers(
      {AnsweredTake5QuestionsModel? answeredTake5QuestionsModel}) async {
    try {
      localDataSource.cacheTake5Step1FalseId(answeredTake5QuestionsModel);
      localDataSource.cacheTake5Step('RiskSelectionScreen');

      LocationModel? currentLocation = localDataSource.getSelectedLocation();
      if (AppConstants.currentSubTrip?.tripType == 3) {
        localDataSource.cacheTake5Step('MissionScreen');
      } else {
        if (currentLocation != null && currentLocation.locationType == 1) {
          localDataSource.cacheTake5Step('LoadingScreen');
        } else {
          localDataSource.cacheTake5Step('UnloadingScreen');
        }
      }
      String? screen = localDataSource.getTake5Step();
      return Right(screen ?? "Done");
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, String>> saveTake5OnSiteRisks(
      {List<OnSiteRiskModel>? onSiteRisks}) async {
    try {
      localDataSource.cacheTake5OnSiteRisks(onSiteRisks ?? []);
      return Right("done");
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, String>> saveTake5EndOperation(
      {Take5OperationModel? take5EndOperationModel}) async {
    try {
      localDataSource.cacheTake5EndOperation(take5EndOperationModel);
      localDataSource
          .cacheTake5Step2StartDateTime(take5EndOperationModel?.dateTime);
      return Right("done");
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, String>> saveTake5Step2StartTime(
      {DateTime? start,
      int? hours,
      int? minutes,
      int? seconds,
      double? finalQuantity}) async {
    try {
      Take5OperationModel? unLoading = localDataSource.getTake5EndOperation();
      unLoading = unLoading?.copyWith(
          hours: hours,
          minutes: minutes,
          seconds: seconds,
          receivedQty: finalQuantity);
      localDataSource.cacheTake5EndOperation(unLoading);
      localDataSource.cacheTake5Step2StartDateTime(start);
      localDataSource.cacheTake5Step("Take5Step2Screen");
      return Right("done");
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, String>> saveTake5Step2Answers(
      {AnsweredTake5QuestionsModel? answeredTake5QuestionsModel}) async {
    try {
      localDataSource.cacheTake5Step2FalseId(answeredTake5QuestionsModel);
      return Right("done");
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, SendTake5ResponseModel>> sendTake5Data(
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
      required int stage}) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      SendTake5ResponseModel result = await remoteDataSource.sendTake5Data(
          languageId: languageId,
          token: token,
          userNumber: userNumber,
          truckId: truckId,
          tripLocationId: tripLocationId,
          tripId: tripId,
          step1: step1,
          step2: step2,
          onSiteRisks: onSiteRisks,
          stage: stage,
          startOperation: startOperation,
          endOperation: endOperation);
      if(stage==1)
        {

        }
      else  if(stage==2)
        {

        }
      else if(stage==3)
        {
          localDataSource.cacheTake5Step("Take5Step2Screen");
        }
      if (stage == 4) {
        localDataSource.clearTake5();
      }
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, String>> saveSelectedLocation(
      {LocationModel? selectedLocation}) async {
    try {
      localDataSource.cacheSelectedLocation(selectedLocation);
      return Right("done");
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, bool>> sendArrivalData({
    required String truckId,
    required String parentTrip,
    required String subTrip,
    required double lat,
    required double lng,
    required DateTime dateTime,
    required int languageId,
    required int locationId,
    required int userNumber,
    String? token,
    required bool isAutomatic
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      bool? result = await remoteDataSource.sendArrivalData(
          languageId: languageId,
          token: token,
          truckId: truckId,
          parentTrip: parentTrip,
          subTrip: subTrip,
          locationId: locationId,
          lat: lat,
          lng: lng,
          dateTime: dateTime,
          userNumber: userNumber,
          isAutomatic:isAutomatic
      );
      localDataSource.clearPlantLocation();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, String>> clearUserData() async {
    try {
      localDataSource.clearTake5();
      // localDataSource.clearCollection();
      secureStorage.deleteSecureData('user Number');
      secureStorage.deleteSecureData('accessToken');
      secureStorage.deleteSecureData('refreshToken');
      secureStorage.deleteSecureData('terms and conditions flag');
      secureStorage.deleteSecureData('device id');
      secureStorage.deleteSecureData('user model');
      secureStorage.deleteSecureData('maintenance start time');
      return Right("done");
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, String>> sendMaintenanceStartTime({
    required String truckId,
    required int userNumber,
    required String parentTrip,
    required double lat,
    required double lng,
    required DateTime dateTime,
    required int languageId,
    String? token,
  }) async {
    secureStorage.writeSecureData('plant maintenance screen','PlantMaintenanceScreen');
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      String result = await remoteDataSource.sendMaintenanceStartTime(
          languageId: languageId,
          token: token,
          truckId: truckId,
          parentTrip: parentTrip,
          lat: lat,
          lng: lng,
          dateTime: dateTime,
          userNumber: userNumber);
      secureStorage.writeSecureData(
          'plant maintenance start time', DateTime.now().toIso8601String());
      final startTimeString =
          await secureStorage.readSecureData('plant maintenance start time');
      AppConstants.plantMaintenanceStartTime = DateTime.now();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, String>> sendMaintenanceEndTime({
    required String truckId,
    required int userNumber,
    required String parentTrip,
    required double lat,
    required double lng,
    required DateTime dateTime,
    required int languageId,
    String? token,
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      String result = await remoteDataSource.sendMaintenanceEndTime(
          languageId: languageId,
          token: token,
          truckId: truckId,
          parentTrip: parentTrip,
          lat: lat,
          lng: lng,
          dateTime: dateTime,
          userNumber: userNumber);
      print(result);
      print(AppStrings.inMaintenance.tr());
      if (result != AppStrings.inMaintenance.tr()) {
        secureStorage.deleteSecureData('plant maintenance start time');
        secureStorage.deleteSecureData('plant maintenance screen');
        AppConstants.plantMaintenanceStartTime=null;
      }
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, GetSubTripStartResponse>> startSubTip({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      GetSubTripStartResponse result = await remoteDataSource.startSubTip(
          languageId: languageId,
          token: token,
          truckId: truckId,
          tripId: tripId,
          userNumber: userNumber);
      secureStorage.deleteSecureData('plant maintenance start time');
      AppConstants.plantMaintenanceStartTime = null;
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, PostToolsResultResponseModel>> postHealthResult({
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
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      PostToolsResultResponseModel result =
          await remoteDataSource.postHealthResult(
              languageId: languageId,
              token: token,
              truckId: truckId,
              userNumber: userNumber,
              questionIds: questionIds,
              lat: lat,
              lng: lng,
              category: category,
              date: date,
              tripId: tripId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, bool>> leavePlant({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    required DateTime date,
    String? token,
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      bool result = await remoteDataSource.leavePlant(
          languageId: languageId,
          token: token,
          truckId: truckId,
          userNumber: userNumber,
          lat: lat,
          lng: lng,
          date: date,
          tripId: tripId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, GetWeightResponseModel>> getWeightInfo({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      GetWeightResponseModel result = await remoteDataSource.getWeightInfo(
          languageId: languageId,
          token: token,
          truckId: truckId,
          userNumber: userNumber,
          tripId: tripId);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, String>> logoutTruck({
    required int userNumber,
    required int languageId,
    required TruckModel? installedTruck,
    String? token,
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      String result = await remoteDataSource.logoutTruck(
        languageId: languageId,
        token: token,
        installedTruck: installedTruck,
        userNumber: userNumber,
      );
      secureStorage.deleteSecureData('installed truck');
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, GetNotificationResponseModel>> getNotification({
    required int userNumber,
    required int languageId,
    required String truckId,
    String? token,
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      GetNotificationResponseModel result =
          await remoteDataSource.getNotification(
        languageId: languageId,
        token: token,
        userNumber: userNumber,
        truckId: truckId,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, String>> saveTake5StartOperation(
      {Take5OperationModel? take5StartOperationModel}) async {
    try {
      localDataSource.cacheTake5StartOperation(take5StartOperationModel);
      return Right("done");
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, String>> confirmConvertTrip({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    String? token,
  }) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      String result = await remoteDataSource.confirmConvertTrip(
          languageId: languageId,
          token: token,
          userNumber: userNumber,
          truckId: truckId,
          tripId: tripId);
      localDataSource.clearCollection();
      localDataSource.clearTake5();
      secureStorage.deleteSecureData('maintenance start time');
      secureStorage.deleteSecureData('plant maintenance start time');
      AppConstants.plantMaintenanceStartTime = null;
      secureStorage.deleteSecureData('maintenance start time');
      secureStorage.deleteSecureData('current sub trip');

      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
