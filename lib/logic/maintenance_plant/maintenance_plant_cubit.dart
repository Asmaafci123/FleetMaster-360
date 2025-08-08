
import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:geolocator/geolocator.dart';

import '../../data/repositories/app_rep.dart';
import '../../data/services/location/location.dart';
import 'maintenance_plant_states.dart';

class MaintenancePlantCubit extends Cubit<MaintenancePlantStates> {
  static MaintenancePlantCubit get(context) => BlocProvider.of(context);
  final AppRepository appRepository;

  MaintenancePlantCubit({required this.appRepository}) : super(InitialMaintenancePlantState());


  Timer? _timer;
  int _seconds = 0;

  Future<void> sendMaintenanceStartTime() async {
    emit(SendMaintenancePlantStartTimeLoading());
    var loc = LocationService();
    await loc.checkPermission();
    Position p = await loc.getCurrentLocation();
    final result = await appRepository.sendMaintenanceStartTime(
        truckId: AppConstants.installedTruck?.truckId??"",
        userNumber: AppConstants.userNumber??0,
        parentTrip:AppConstants.currentParentTrip?.tripId??"",
        lat: p.latitude, lng: p.longitude, dateTime: DateTime.now(),
        languageId: AppConstants.languageId??2,
        token: AppConstants.accessToken
        );
    result.fold((failure) {
      emit(SendMaintenancePlantStartTimeFail(failure.message));
    }, (getSendMaintenancePlantStartTime) {
      AppConstants.plantMaintenanceStartTime=DateTime.now();
      _startTimerFrom(AppConstants.plantMaintenanceStartTime!);
      emit(SendMaintenancePlantStartTimeSuccess());
    });
  }


  void _startTimerFrom(DateTime start) {
    _timer?.cancel();

    _seconds = DateTime.now().difference(start).inSeconds;
    emit(MaintenancePlantTimerStarted(_seconds));
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      _seconds++;
      emit(MaintenancePlantTimerUpdated(_seconds));
    });
  }

  void initMaintenance()async {
    if (AppConstants.plantMaintenanceStartTime != null) {
      _startTimerFrom(AppConstants.plantMaintenanceStartTime!);
    } else {
      await sendMaintenanceStartTime();
    }
  }

  Future<void> sendMaintenanceEndTime() async {
    emit(SendMaintenancePlantEndTimeLoading());
    var loc = LocationService();
    await loc.checkPermission();
    Position p = await loc.getCurrentLocation();
    final result = await appRepository.sendMaintenanceEndTime(
        truckId: AppConstants.installedTruck?.truckId??"",
        userNumber: AppConstants.userNumber??0,
        parentTrip:AppConstants.currentParentTrip?.tripId??"",
        lat: p.latitude, lng: p.longitude, dateTime: DateTime.now(),
        languageId: AppConstants.languageId??2,
        token: AppConstants.accessToken
    );
    result.fold((failure) {
      emit(SendMaintenancePlantEndTimeFail(failure.message));
    }, (getSendMaintenancePlantEndTime) {
      if(getSendMaintenancePlantEndTime==AppStrings.maintenanceCompleted.tr())
        {
          _timer?.cancel();
        }
      // AppConstants.plantMaintenanceStartTime=null;
      emit(SendMaintenancePlantEndTimeSuccess(getSendMaintenancePlantEndTime));
    });
  }
}