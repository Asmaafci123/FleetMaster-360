import 'dart:convert';
import 'package:dartz/dartz.dart';
import '../../core/error/exceptions.dart';
import '../../core/error/failure.dart';
import '../data_sources/local_data_source.dart';
import '../data_sources/remote_data_source.dart';
import '../data_sources/secure_storage.dart';
import '../models/responses/get_all_risks/get_all_risks_response.dart';
import '../models/responses/get_precheck_questions_response/get_precheck_questions_response.dart';
import '../models/responses/get_stop_options_response/get_stop_options_response.dart';
import '../models/responses/get_sub_trip_details_response/get_sub_trip_details_response.dart';
import '../models/responses/get_tools_response/get_tools_response.dart';
import '../models/responses/get_trcuk_list/get_truck_collection_response.dart';
import '../models/responses/get_trips_response/get_trips_response.dart';
import '../models/responses/get_truck_faults_response/get_truck_faults_response.dart';
import '../models/responses/get_truck_maintenance_result_response/get_truck_maintenance_result_response.dart';
import '../models/responses/post_tools_result_response/post_tools_result_response.dart';
import '../models/responses/truck_installation_response/truck_installation_response.dart';
import '../services/network/network.dart';

abstract class AppRepository {
  Future<Either<Failure, GetAllRisksResponseModel>> getAllRisks();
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

  // Future<Either<Failure,GetHealthQuestionResponseModel>>getHealthQuestions({
  //   required int userNumber,
  //   required int languageId,
  //   required String truckId,
  //   required int tripId,
  //   String? token,
  // });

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

  Future<Either<Failure, GetTruckFaultsResponseModel>>getTruckFaults({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    String? token,
  });

  Future<Either<Failure, GetTruckMaintenanceResultResponseModel>>getTruckMaintenanceResult({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    String? token,
  });

  Future<Either<Failure, String>>sendLoadingDriverComment({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    required String loadingDriverComment,
    String? token,
  });

  Future<Either<Failure, GetStopOptionsResponseModel>>getStopOptions({
    required int languageId,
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
  Future<Either<Failure, GetAllRisksResponseModel>> getAllRisks() async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      GetAllRisksResponseModel result = await remoteDataSource.getAllRisks();
      localDataSource.cacheAllRisks(result.data);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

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
          .getTruckCollection(adminNumber: adminNumber, languageId: languageId);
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

  // @override
  // Future<Either<Failure,GetHealthQuestionResponseModel>>getHealthQuestions({
  //   required int userNumber,
  //   required int languageId,
  //   required String truckId,
  //   required int tripId,
  //   String? token,
  // })async
  // {
  //   if (await networkInfo.isConnected == false) {
  //     return const Left(DeviceConnectivityFailure());
  //   }
  //   try {
  //     GetHealthQuestionResponseModel result = await remoteDataSource.getHealthQuestions(
  //         languageId: languageId, token: token,truckId: truckId,userNumber: userNumber,tripId: tripId);
  //     return Right(result);
  //   } on ServerException catch (e) {
  //     return Left(ServerFailure(e.message));
  //   }
  // }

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
          'maintenance start time',result.data.startTime?.toIso8601String());
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, GetTruckMaintenanceResultResponseModel>>getTruckMaintenanceResult({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    String? token,
  })async
  {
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
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }


  @override
  Future<Either<Failure, String>>sendLoadingDriverComment({
    required int userNumber,
    required int languageId,
    required String truckId,
    required String tripId,
    required double lat,
    required double lng,
    required String loadingDriverComment,
    String? token,
  })async
  {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      String result =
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
  Future<Either<Failure, GetStopOptionsResponseModel>>getStopOptions({
    required int languageId,
    String? token,
  })async
  {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      GetStopOptionsResponseModel result =
      await remoteDataSource.getStopOptions(
          languageId: languageId,
          token: token,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
