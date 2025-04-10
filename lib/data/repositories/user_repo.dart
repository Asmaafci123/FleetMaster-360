import 'dart:convert';

import 'package:dartz/dartz.dart';
import '../../core/error/exceptions.dart';
import '../../core/error/failure.dart';
import '../data_sources/remote_data_source.dart';
import '../data_sources/secure_storage.dart';
import '../models/responses/get_assigned_trips/get_assigned_trips_response.dart';
import '../models/responses/get_current_trip/get_current_trip_response.dart';
import '../models/responses/get_user_info_response/get_user_info_response.dart';
import '../models/responses/user_login_response/user_login_response.dart';
import '../services/network/network.dart';

abstract class UserRepository {
  Future<Either<Failure, UserLoginResponseModel>> loginUser(
      {required int userNumber,
      required String password,
      required String? deviceId,
        required bool? isAdmin,
      required int languageId});

  // Future<Either<Failure, UserLoginResponseModel>> loginUser(
  //     {required int driverNumber, required String password, required int languageId});

  Future<Either<Failure, GetAssignedTripsResponseModel>> getAssignedTrips(
      {required int driverNumber});

  Future<Either<Failure, GetCurrentTripResponseModel>> getCurrentTrip(
      {required int driverNumber});


  Future<Either<Failure, GetUserInfoResponseModel>>getUserInfo(
      { required int userNumber,
        required int languageId,
        String? token,});
}

class UserRepositoryImpl extends UserRepository {
  // final LocalDataSource localDataSource;
  final RemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  final SecureStorage secureStorage;

  UserRepositoryImpl({
    required this.remoteDataSource,
    required this.secureStorage,
    // required this.localDataSource,
    required this.networkInfo,
  });

  // @override
  // Future<Either<Failure, UserLoginResponseModel>> loginUser(
  //     {required int driverNumber, required String password, required int languageId}) async {
  //   //check device connectivity
  //   if (await networkInfo.isConnected == false) {
  //     return const Left(DeviceConnectivityFailure());
  //   }
  //   try {
  //     UserLoginResponseModel result = await remoteDataSource.loginUser(
  //         driverNumber: driverNumber, password: password,languageId: languageId);
  //     secureStorage.writeSecureData(
  //         'driver id', result.data.userNumber.toString());
  //     secureStorage.writeSecureData(
  //         'driver accessToken', result.data.tokenModel.accessToken);
  //     secureStorage.writeSecureData(
  //         'driver user refreshToken', result.data.tokenModel.refreshToken);
  //     secureStorage.writeSecureData('driver terms and conditions flag',
  //         result.data.termsAndConditionsAccept.toString());
  //     return Right(result);
  //   } on ServerException catch (e) {
  //     return Left(ServerFailure(e.message));
  //   }
  // }

  @override
  Future<Either<Failure, GetAssignedTripsResponseModel>> getAssignedTrips(
      {required int driverNumber}) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      GetAssignedTripsResponseModel result =
          await remoteDataSource.getAssignedTrips(driverNumber: driverNumber);
      //  localDataSource.cacheUser(result.data.userAPIModel);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, GetCurrentTripResponseModel>> getCurrentTrip(
      {required int driverNumber}) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      GetCurrentTripResponseModel result =
          await remoteDataSource.getCurrentTrip(driverNumber: driverNumber);
      //  localDataSource.cacheUser(result.data.userAPIModel);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, UserLoginResponseModel>> loginUser(
      {required int userNumber,
        required String password,
        required String? deviceId,
        required bool? isAdmin,
        required int languageId}) async {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      UserLoginResponseModel result = await remoteDataSource.loginUser(
          userNumber:userNumber,
          password: password,
          languageId: languageId,
          isAdmin: isAdmin,
          deviceId: deviceId);
      secureStorage.writeSecureData(
          'user Number', result.data.userNumber.toString());
      secureStorage.writeSecureData(
          'accessToken', result.data.tokenModel.accessToken);
      secureStorage.writeSecureData(
          'refreshToken', result.data.tokenModel.refreshToken);
      secureStorage.writeSecureData('terms and conditions flag',
          result.data.termsAndConditionsAccept.toString());
      print("device id : $deviceId");
      if(isAdmin==true)
        {
          secureStorage.writeSecureData('device id',deviceId);
        }
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }


  @override
  Future<Either<Failure, GetUserInfoResponseModel>>getUserInfo(
      { required int userNumber,
        required int languageId,
        String? token,})async
  {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      GetUserInfoResponseModel result =
      await remoteDataSource.getUserInfo(userNumber: userNumber,languageId: languageId,token: token);
      secureStorage.writeSecureData(
          'user model', jsonEncode(result.toJson()));
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
