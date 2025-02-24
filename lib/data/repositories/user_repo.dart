import 'package:dartz/dartz.dart';
import 'package:fms/data/models/responses/user_login_reponse/user_login_response.dart';
import '../../core/error/exceptions.dart';
import '../../core/error/failure.dart';
import '../../core/services/network/network.dart';
import '../data_sources/remote_data_source.dart';
import '../models/responses/get_assigned_trips/get_assigned_trips_response.dart';
import '../models/responses/get_current_trip/get_current_trip_response.dart';

abstract class UserRepository {
  Future<Either<Failure, UserLoginResponseModel>> loginUser(
      {required int driverNumber, required String password});

  Future<Either<Failure,GetAssignedTripsResponseModel>> getAssignedTrips(
      {required int driverNumber});

  Future<Either<Failure,GetCurrentTripResponseModel>> getCurrentTrip(
      {required int driverNumber});
}

class UserRepositoryImpl extends UserRepository{
 // final LocalDataSource localDataSource;
  final RemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  UserRepositoryImpl(
     {
   required this.remoteDataSource,
    // required this.localDataSource,
     required this.networkInfo,
 }
  );


  @override
  Future<Either<Failure, UserLoginResponseModel>> loginUser(
      {required int driverNumber, required String password}) async {
    //check device connectivity
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      UserLoginResponseModel result = await remoteDataSource.loginUser(
          driverNumber: driverNumber, password: password);
    //  localDataSource.cacheUser(result.data.userAPIModel);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
  @override
  Future<Either<Failure,GetAssignedTripsResponseModel>> getAssignedTrips(
      {required int driverNumber})async
  {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      GetAssignedTripsResponseModel result = await remoteDataSource.getAssignedTrips(
          driverNumber: driverNumber);
      //  localDataSource.cacheUser(result.data.userAPIModel);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
  @override
  Future<Either<Failure,GetCurrentTripResponseModel>> getCurrentTrip(
      {required int driverNumber})async
  {
    if (await networkInfo.isConnected == false) {
      return const Left(DeviceConnectivityFailure());
    }
    try {
      GetCurrentTripResponseModel result = await remoteDataSource.getCurrentTrip(
          driverNumber: driverNumber);
      //  localDataSource.cacheUser(result.data.userAPIModel);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }
}