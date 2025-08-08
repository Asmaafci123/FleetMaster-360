import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/error/exceptions.dart';
import 'package:fms/core/error/failure.dart';
import 'package:fms/data/data_sources/remote_data_source.dart';
import 'package:fms/data/data_sources/secure_storage.dart';
import 'package:fms/data/models/responses/get_user_info_response/get_user_info_response.dart';
import 'package:fms/data/models/responses/user_login_response/user_login_response.dart';
import 'package:fms/data/services/network/network.dart';

abstract class UserRepository {
  Future<Either<Failure, UserLoginResponseModel>> loginUser(
      {required int userNumber,
      required String password,
      required String? deviceId,
        required bool? isAdmin,
      required int languageId});


  Future<Either<Failure, GetUserInfoResponseModel>>getUserInfo(
      { required int userNumber,
        required int languageId,
        String? token,});
}

class UserRepositoryImpl extends UserRepository {
  final RemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  final SecureStorage secureStorage;

  UserRepositoryImpl({
    required this.remoteDataSource,
    required this.secureStorage,
    required this.networkInfo,
  });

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
          'user accessToken', result.data.tokenModel.accessToken);
      print(result.data.tokenModel.accessToken);
      secureStorage.writeSecureData(
          'user refreshToken', result.data.tokenModel.refreshToken);
      secureStorage.writeSecureData('terms and conditions flag',
          result.data.termsAndConditionsAccept.toString());
      AppConstants.accessToken =
      await secureStorage.readSecureData('user accessToken');
      print(AppConstants.accessToken);
      AppConstants.refreshToken =
      await secureStorage.readSecureData('user refreshToken');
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
          'user model', jsonEncode(result.data.toJson()));
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}
