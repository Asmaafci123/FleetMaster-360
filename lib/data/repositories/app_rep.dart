import 'package:dartz/dartz.dart';

import '../../core/error/exceptions.dart';
import '../../core/error/failure.dart';
import '../../core/services/network/network.dart';
import '../data_sources/local_data_source.dart';
import '../data_sources/remote_data_source.dart';
import '../models/responses/get_all_risks/get_all_risks_response.dart';
import '../models/responses/get_trcuk_list/get_truck_collection_response.dart';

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
}

class AppRepositoryImpl extends AppRepository {
  final LocalDataSource localDataSource;
  final RemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  AppRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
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
}
