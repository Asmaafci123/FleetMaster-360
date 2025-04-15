import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/data/models/truck_model/truck_model.dart';
import 'package:fms/logic/truck_installations/truck_states.dart';
import '../../data/repositories/app_rep.dart';
import '../../main.dart';

class TruckCubit extends Cubit<TruckStates> {
  static TruckCubit get(context) => BlocProvider.of(context);
  final AppRepository appRepository;

  TruckCubit({required this.appRepository}) : super(InitialTruckState());
 // List<String> trucks = ['ABC123', 'XYZ789', 'LMN456'];

  TextEditingController phoneNumberController = TextEditingController();
  String errorMessage = '';
  // List<TruckModel> trucks =[
  //   TruckModel(
  //       truckNumber: 'ABC123',
  //       truckId:"1",
  //       truckStatus: "فى الصيانة",
  //       truckLocationLat: 12.12,
  //       truckLocationLong: 13.13,
  //     truckLastCheck:'قبل ساعة' ,
  //     truckLastLocation: 'القاهرة',
  //       truckModel: '',
  //       truckYear: '',
  //       truckManufacturer: '',
  //       truckChassis: '',
  //       truckEngine: '',
  //       truckLicenseNumber: '',
  //       truckPhoneNumber: ''
  //   ),
  //   TruckModel(
  //       truckNumber: 'XYZ789',
  //       truckId:"2",
  //       truckStatus: "فى الصيانة",
  //       truckLocationLat: 12.12,
  //       truckLocationLong: 13.13,
  //       truckLastCheck:'قبل ساعة' ,
  //       truckLastLocation: 'القاهرة',
  //       truckModel: '', truckYear: '',
  //       truckManufacturer: '',
  //       truckChassis: '',
  //       truckEngine: '',
  //       truckLicenseNumber: '',
  //       truckPhoneNumber: ''
  //   ),
  //   TruckModel(
  //       truckNumber: 'LMN456',
  //       truckId:"2",
  //       truckStatus: "فى الصيانة",
  //       truckLocationLat: 12.12,
  //       truckLocationLong: 13.13,
  //       truckLastCheck:'قبل ساعة' ,
  //       truckLastLocation: 'القاهرة',
  //       truckModel: '',
  //       truckYear: '',
  //       truckManufacturer: '',
  //       truckChassis: '',
  //       truckEngine: '',
  //       truckLicenseNumber: '',
  //       truckPhoneNumber: ''
  //   ),
  // ];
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
        languageId:AppConstants.languageId??2); //delete spaces in password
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
}
