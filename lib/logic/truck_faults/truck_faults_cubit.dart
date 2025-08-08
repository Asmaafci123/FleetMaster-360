import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/data/models/truck_model/truck_model.dart';
import 'package:geolocator/geolocator.dart';
import '../../core/constants/app_constants.dart';
import '../../data/models/truck_faults_model/truck_faults_model.dart';
import '../../data/repositories/app_rep.dart';
import '../../data/services/location/location.dart';
import 'truck_faults_states.dart';

class TruckFaultsCubit extends Cubit<MalFunctionsStates> {
  static TruckFaultsCubit  get(context) => BlocProvider.of(context);
  final AppRepository appRepository;

  TruckFaultsCubit({required this.appRepository}) : super(InitialMalFunctionsState());


  List<TruckFaultsModel>truckFaults=[];

  Future<void>getTruckFaults() async {
    emit(GetMalFunctionsLoading());
    var loc = LocationService();
    await loc.checkPermission();
    Position p = await loc.getCurrentLocation();
    final result = await appRepository.getTruckFaults(
        userNumber: AppConstants.userNumber??0,
        truckId: AppConstants.installedTruck?.truckId.toString() ?? "",
        languageId: AppConstants.languageId ?? 2,
      tripId: AppConstants.currentSubTrip?.tripId ?? "",
      token: AppConstants.accessToken,
      lat: p.latitude,
      lng: p.longitude,
    );
    result.fold((failure) {
      emit(GetMalFunctionsFail(failure.message));
    }, (getMalFunctionsResponse) {
      AppConstants.maintenanceStartDateTime=getMalFunctionsResponse.data.startTime;
      truckFaults=getMalFunctionsResponse.data.truckFaults;
      emit(GetMalFunctionsSuccess());
    });
  }

  TruckModel? replacedTruck;
  String? truckMaintenanceResult;

  Future<void>getTruckMaintenanceResult() async {
    emit(GetTruckMaintenanceResultLoading());
    var loc = LocationService();
    await loc.checkPermission();
    Position p = await loc.getCurrentLocation();
    final result = await appRepository.getTruckMaintenanceResult(
      userNumber: AppConstants.userNumber??0,
      truckId: AppConstants.installedTruck?.truckId.toString() ?? "",
      languageId: AppConstants.languageId ?? 2,
      tripId: AppConstants.currentSubTrip?.tripId ?? "",    lat: p.latitude,
      lng: p.longitude,
        token: AppConstants.accessToken
    );
    result.fold((failure) {
      emit(GetTruckMaintenanceResultFail(failure.message));
    }, (getTruckMaintenanceResultResponse) {
      truckMaintenanceResult=getTruckMaintenanceResultResponse.message;
      emit(GetTruckMaintenanceResultSuccess(truckMaintenanceResult));
    });
  }
}