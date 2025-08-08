import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/app_core.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/data/models/truck_model/truck_model.dart';
import 'package:fms/logic/truck_installations/truck_states.dart';
import '../../data/repositories/app_rep.dart';

class TruckCubit extends Cubit<TruckStates> {
  static TruckCubit get(context) => BlocProvider.of(context);
  final AppRepository appRepository;

  TruckCubit({required this.appRepository}) : super(InitialTruckState());
  TextEditingController phoneNumberController = TextEditingController();
  String errorMessage = '';
  TruckModel? currentTruck;
  void changeSelectedTruck(TruckModel? truck) {
    currentTruck=truck;
    emit(ChangeCurrentTruckSuccess());
  }

  List<TruckModel>truckCollection=[];
  Future<void>getTruckCollection()async
  {
    emit(GetTruckCollectionLoading());
    final result = await appRepository.getTruckCollection(
        adminNumber:AppConstants.userNumber??0,
        languageId:AppConstants.languageId??2,
        token: AppConstants.accessToken); //delete spaces in password
    result.fold((failure) {
      emit(GetTruckCollectionFail(failure.message));
    }, (getTruckCollectionResponse) {
      initializeService();
      truckCollection=getTruckCollectionResponse.data;
      emit(GetTruckCollectionSuccess());
    });
  }

  Future<void>installTruck()async
  {
    emit(InstallTruckLoading());
    final result = await appRepository.installTruck(
        userNumber:AppConstants.userNumber.toString()??"0",
        token: AppConstants.accessToken,
        deviceId: AppConstants.deviceId??"",
        truckNumber: currentTruck!.truckNumber??"0",
        truckId: currentTruck!.truckId??"0",
        truckPhoneNumber: phoneNumberController.text??"0",
        languageId:AppConstants.languageId??2);
    result.fold((failure) {
      emit(InstallTruckFail(failure.message));
    }, (installTruckResponse) {
     // initializeService();
      AppConstants.installedTruck=installTruckResponse.data;
      emit(InstallTruckSuccess());
    });
  }


  Future<void>logoutTruck()async
  {
    emit(LogoutTruckLoading());
    final result = await appRepository.logoutTruck(
        userNumber:AppConstants.userNumber??0,
        token: AppConstants.accessToken,
        installedTruck: AppConstants.installedTruck,
        languageId:AppConstants.languageId??2,);
    result.fold((failure) {
      emit(LogoutTruckFail(failure.message));
    }, (logoutTruckResponse) {
      AppConstants.installedTruck=null;
      emit(LogoutTruckSuccess());
    });
  }

}
