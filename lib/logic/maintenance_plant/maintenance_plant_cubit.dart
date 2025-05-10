
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:geolocator/geolocator.dart';

import '../../data/repositories/app_rep.dart';
import '../../data/services/location/location.dart';
import 'maintenance_plant_states.dart';

class MaintenancePlantCubit extends Cubit<MaintenancePlantStates> {
  static MaintenancePlantCubit get(context) => BlocProvider.of(context);
  final AppRepository appRepository;

  MaintenancePlantCubit({required this.appRepository}) : super(InitialMaintenancePlantState());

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
        languageId: AppConstants.languageId??2
        );
    result.fold((failure) {
      emit(SendMaintenancePlantStartTimeFail(failure.message));
    }, (getSendMaintenancePlantStartTime) {
      AppConstants.maintenanceStartDateTime=DateTime.now();
      emit(SendMaintenancePlantStartTimeSuccess());
    });
  }


  Future<void> sendMaintenanceEndTime() async {
    emit(SendMaintenancePlantEndTimeLoading());
    var loc = LocationService();
    await loc.checkPermission();
    Position p = await loc.getCurrentLocation();
    final result = await appRepository.sendMaintenanceStartTime(
        truckId: AppConstants.installedTruck?.truckId??"",
        userNumber: AppConstants.userNumber??0,
        parentTrip:AppConstants.currentParentTrip?.tripId??"",
        lat: p.latitude, lng: p.longitude, dateTime: DateTime.now(),
        languageId: AppConstants.languageId??2
    );
    result.fold((failure) {
      emit(SendMaintenancePlantEndTimeFail(failure.message));
    }, (getSendMaintenancePlantEndTime) {

      emit(SendMaintenancePlantEndTimeSuccess());
    });
  }
}