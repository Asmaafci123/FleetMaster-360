import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/data/models/truck_model/truck_model.dart';
import 'package:fms/logic/truck_installations/truck_states.dart';
import '../../data/repositories/app_rep.dart';

class TruckCubit extends Cubit<TruckStates> {
  static TruckCubit get(context) => BlocProvider.of(context);
  final AppRepository appRepository;

  TruckCubit({required this.appRepository}) : super(InitialTruckState());
 // List<String> trucks = ['ABC123', 'XYZ789', 'LMN456'];

  TextEditingController phoneNumberController = TextEditingController();
  String errorMessage = '';
  List<TruckModel> trucks =[
    TruckModel(
        truckNumber: 'ABC123',
        truckId:"1",
        truckStatus: "فى الصيانة",
        truckLocationLat: 12.12,
        truckLocationLong: 13.13,
      truckLastCheck:'قبل ساعة' ,
      truckLastLocation: 'القاهرة', truckModel: '', truckYear: '', truckManufacturer: '', truckChassis: '', truckEngine: '', truckLicenseNumber: ''
    ),
    TruckModel(
        truckNumber: 'XYZ789',
        truckId:"2",
        truckStatus: "فى الصيانة",
        truckLocationLat: 12.12,
        truckLocationLong: 13.13,
        truckLastCheck:'قبل ساعة' ,
        truckLastLocation: 'القاهرة',
        truckModel: '', truckYear: '', truckManufacturer: '', truckChassis: '', truckEngine: '', truckLicenseNumber: ''
    ),
    TruckModel(
        truckNumber: 'LMN456',
        truckId:"2",
        truckStatus: "فى الصيانة",
        truckLocationLat: 12.12,
        truckLocationLong: 13.13,
        truckLastCheck:'قبل ساعة' ,
        truckLastLocation: 'القاهرة',
        truckModel: '', truckYear: '', truckManufacturer: '', truckChassis: '', truckEngine: '', truckLicenseNumber: ''
    ),
  ];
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
        adminNumber:AppConstants.adminNumber??0,
        languageId: 1); //delete spaces in password
    result.fold((failure) {
      emit(GetTruckCollectionFail(failure.message));
    }, (getTruckCollectionResponse) {
      truckCollection=getTruckCollectionResponse.data;
      emit(GetTruckCollectionSuccess());
    });
  }
}
