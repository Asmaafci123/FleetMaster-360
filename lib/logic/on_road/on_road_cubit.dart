import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/data/models/cause_of_truck_failure/cause_of_truck_failure.dart';
import 'package:fms/data/models/stop_option_model/stop_option_model.dart';
import 'package:fms/logic/user/user_state.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import '../../data/models/cash_payment_method_model/cash_payment_method_model.dart';
import '../../data/models/gas_station_model/gas_station_model.dart';
import '../../data/models/risk_model/risk_model.dart';
import '../../data/models/way_to_deal_with_truck_breakdowns/way_to_deal_with_truck_breakdowns.dart';
import '../../data/repositories/app_rep.dart';
import '../../data/services/location/location.dart';
import 'on_road_state.dart';

class OnRoadCubit extends Cubit<OnRoadStates> {
  static OnRoadCubit get(context) => BlocProvider.of(context);
  final AppRepository appRepository;

  OnRoadCubit({required this.appRepository}) : super(InitialOnRoadState());
  TextEditingController serialNumberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  List<RiskModel> allRisks = [
    // RiskModel(riskId: "1", riskDescriptionEnglish: "Risk 1", riskDescriptionArabic: "خطر 1", lat:"27.201684003440754" , long: "31.010839850388884", done:0),
    //  RiskModel(riskId: "2", riskDescriptionEnglish: "Risk 2", riskDescriptionArabic: "خطر 2", lat:"27.168067200933788" , long: " 31.17792170235203", done:0),
    //   RiskModel(riskId: "3", riskDescriptionEnglish: "Risk 3", riskDescriptionArabic: "خطر 3", lat:"27.188691641920922" , long: "31.1015127276236", done:0),
  ];

  Future<void> getAllRisks() async {
    emit(GetAllRisksSuccess());
    // emit(GetAllRisksLoading());
    // final result = await appRepository.getAllRisks();//delete spaces in password
    // result.fold((failure) {
    //   emit(GetAllRisksFail(failure.message));
    // },(allRisksResponse){
    //   allRisks=allRisksResponse.data;
    //   emit(GetAllRisksSuccess());
    // });
  }

  int selectedIndex = 2;

  void changeSelectedIndex(int index) {
    selectedIndex = index;
    emit(ChangeSelectedIndexSuccess());
  }

  List<StopOptionModel> stopOptionsDynamic = [];
  Future<void> getStopOptions() async {
    emit(GetStopOptionsLoading());
    final result = await appRepository.getStopOptions(
        languageId: AppConstants.languageId ?? 2,token: AppConstants.accessToken); //delete spaces in password
    result.fold((failure) {
      emit(GetStopOptionsFail(failure.message));
    }, (getStopOptions) {
      stopOptionsDynamic = getStopOptions.data ?? [];
      emit(GetStopOptionsSuccess());
    });
  }

  StopOptionModel? selectedStopOption;
  Timer? _timer;
  Duration elapsedTime = Duration.zero;

  DateTime? startStopDate;
  DateTime? endStopTime;
  void changeSelectedStopOption(StopOptionModel option) {
    _timer?.cancel();
    elapsedTime = Duration.zero;
    selectedStopOption = option;
    emit(ChangeSelectedStopOptionSuccess());
  }

  void startStopTimer() {
    _timer?.cancel();
    elapsedTime = Duration.zero;
    startStopDate = DateTime.now();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      elapsedTime += Duration(seconds: 1);
      emit(UpdateStopTimerSuccess());
    });
  }

  void stopTimer() {
    _timer?.cancel();
    endStopTime = DateTime.now();
    emit(StopTimerSuccess());
  }

  Future<void> sendStopData() async {
    emit(SendStopDataLoading());
    try
    {
      var loc=LocationService();
      Position p=await loc.getCurrentLocation();
      final result = await appRepository.sendStopData(
        languageId: AppConstants.languageId ?? 2,
        userNumber: AppConstants.userNumber ?? 0,
        lat:p.latitude,
        lng: p.longitude,
        startDate: startStopDate ?? DateTime.now(),
        endDate: endStopTime ?? DateTime.now(),
        tripId: AppConstants.currentSubTrip?.tripId ?? "",
        truckId: AppConstants.installedTruck?.truckId.toString() ?? "",
        stopOptionId:int.parse(selectedStopOption?.id??"",
        ),
        token: AppConstants.accessToken
      );
      elapsedTime = Duration.zero;
      selectedStopOption = null;
      result.fold((failure) {
        emit(SendStopDataFail(failure.message));
      }, (getStopOptions) {
        emit(SendStopDataSuccess());
      });
    } catch (e, stackTrace) {
      print('حدث خطأ أثناء إرسال بيانات التوقف: $e');
      print('StackTrace: $stackTrace');
      emit(SendStopDataFail(e.toString()));
    }
  }

  List<GasStationModel>? gasStations;
  List<CashPaymentMethodModel>?cashPaymentMethods;

  Future<void> getFuelData() async {
    emit(GetFuelDataLoading());
      final result = await appRepository.getFuelData(
          languageId: AppConstants.languageId ?? 2,
          userNumber: AppConstants.userNumber ?? 0,
        token: AppConstants.accessToken
      );
      result.fold((failure) {
        emit( GetFuelDataFail(failure.message));
      }, (getFuelDataResponse) {
        gasStations=getFuelDataResponse.data.gasStations;
        cashPaymentMethods=getFuelDataResponse.data.cashPaymentMethodModel;
        emit( GetFuelDataSuccess());
      });
  }

  GasStationModel? selectedGasStation;
  CashPaymentMethodModel? selectedCashPaymentMethodModel;
  void changeSelectedGasStation( GasStationModel gasStation) {
    selectedGasStation = gasStation;
    emit(ChangeSelectedGasStationSuccess());
  }

  void changeSelectedCashPaymentMethod(CashPaymentMethodModel cashPaymentMethodModel) {
    selectedCashPaymentMethodModel= cashPaymentMethodModel;
    emit(ChangeSelectedCashPaymentMethodSuccess());
  }

  TextEditingController numberOfKilometersController=TextEditingController();
  TextEditingController doubleFuelQuantityInnLitersController=TextEditingController();
  TextEditingController fuelCostController=TextEditingController();
  TextEditingController driverCommentController=TextEditingController();

  List<File> imagesNumberOfKilometers= [];
  List<File> images= [];
  Future<void> pickImages(int index) async {
    if(index==0)
      {
        final pickedFiles = await ImagePicker().pickMultiImage();
        imagesNumberOfKilometers = pickedFiles.map((file) => File(file.path)).toList();
      }
    else{
      final pickedFiles = await ImagePicker().pickMultiImage();
      images= pickedFiles.map((file) => File(file.path)).toList();
    }
    emit(SelectImagesNumberOfKilometersSuccess());
  }



  Future<void>sendFuelData() async {
    emit( SendFuelDataLoading());
    var loc=LocationService();
    Position p=await loc.getCurrentLocation();
    final result = await appRepository.sendFuelData(
      languageId: AppConstants.languageId ?? 2,
      userNumber: AppConstants.userNumber ?? 0,
        token: AppConstants.accessToken,
        gasStationId: selectedGasStation?.id??"",
        lat: p.latitude,
        lng: p.longitude,
        tripId: AppConstants.currentSubTrip?.tripId??"",
        truckId: AppConstants.installedTruck?.truckId??"",
        numberOfKilometers:double.parse(numberOfKilometersController.text),
        doubleFuelQuantityInnLiters:double.parse(doubleFuelQuantityInnLitersController.text),
        fuelCost:double.parse(fuelCostController.text),
        cashPaymentMethodId: selectedCashPaymentMethodModel?.id??"",
        driverComment: driverCommentController.text,
        images: images,
        numberOfKilometersImages: imagesNumberOfKilometers
    );
    result.fold((failure) {
      emit(SendFuelDataFail(failure.message));
    }, (sendFuelDataResponse) {

      emit(SendFuelDataSuccess());
    });
  }


  List<CauseOfTruckFailureModel>causesOfTruckFailure=[];
  List<WayToDealWithTruckBreakdownsModel>waysToDealWithTruckBreakdowns=[];
  Future<void> getMaintenanceData() async {
    emit(GetMaintenanceDataLoading());
    final result = await appRepository.getMaintenanceData(
        languageId: AppConstants.languageId ?? 2,
        userNumber: AppConstants.userNumber ?? 0,
        token: AppConstants.accessToken,
        truckId:AppConstants.installedTruck?.truckId??"",
        tripId:AppConstants.currentSubTrip?.tripId??""
    );
    result.fold((failure) {
      emit( GetMaintenanceDataFail(failure.message));
    }, (getMaintenanceDataResponse) {
      causesOfTruckFailure=getMaintenanceDataResponse.data.causesOfTruckFailure;
      waysToDealWithTruckBreakdowns=getMaintenanceDataResponse.data.waysToDealWithTruckBreakdowns;
      emit(GetMaintenanceDataSuccess());
    });
  }

  CauseOfTruckFailureModel? selectedCauseOfTruckFailure;
  WayToDealWithTruckBreakdownsModel? selectedWayToDealWithTruckBreakdowns;

  void changeSelectedCauseOfTruckFailure(CauseOfTruckFailureModel causeOfTruckFailure)
  {
    selectedCauseOfTruckFailure=causeOfTruckFailure;
    emit(ChangeSelectedCauseOfTruckFailureSuccess());
  }

  void changeSelectedWayToDealWithTruckBreakdowns(WayToDealWithTruckBreakdownsModel  wayToDealWithTruckBreakdowns)
  {
    selectedWayToDealWithTruckBreakdowns=wayToDealWithTruckBreakdowns;
    emit(ChangeSelectedWayToDealWithTruckBreakdownsSuccess());
  }
  TextEditingController maintenanceNoteController = TextEditingController();


  Future<void>sendStopStartTime(String type) async {
    emit(SendStopStartTimeLoading());
    var loc=LocationService();
    Position p=await loc.getCurrentLocation();
    final result = await appRepository.sendStopStartTime(
        languageId: AppConstants.languageId ?? 2,
        userNumber: AppConstants.userNumber ?? 0,
        token: AppConstants.accessToken,
        lat: p.latitude,
        lng: p.longitude,
        tripId: AppConstants.currentSubTrip?.tripId??"",
        truckId: AppConstants.installedTruck?.truckId??"",
        driverComment: maintenanceNoteController.text,
        causeOfFailure: selectedCauseOfTruckFailure?.id??"",
        wayOfDeal:selectedWayToDealWithTruckBreakdowns?.id??"",
        type: type,
      startTime: DateTime.now()
    );
    result.fold((failure) {
      emit(SendStopStartTimeFail(failure.message));
    }, (sendStopStartTimeResponse) {
      AppConstants.stopModel=sendStopStartTimeResponse.data;
      emit(SendStopStartTimeSuccess());
    });
  }


  Future<void>sendStopEndTime(String type) async {
    emit(SendStopEndTimeLoading());
    var loc=LocationService();
    Position p=await loc.getCurrentLocation();
    final result = await appRepository.sendStopEndTime(
        languageId: AppConstants.languageId ?? 2,
        userNumber: AppConstants.userNumber ?? 0,
        token: AppConstants.accessToken,
        lat: p.latitude,
        lng: p.longitude,
        tripId: AppConstants.currentSubTrip?.tripId??"",
        truckId: AppConstants.installedTruck?.truckId??"",
        driverComment:  AppConstants.stopModel?.driverComment??"",
        causeOfFailure: AppConstants.stopModel?.causeOfFailure??"",
        wayOfDeal:AppConstants.stopModel?.wayOfDeal??"",
        type: type
    );
    result.fold((failure) {
      emit(SendStopEndTimeFail(failure.message));
    }, (sendStopStartTimeResponse) {
      emit(SendStopEndTimeSuccess());
    });
  }
   Timer? timer;
  Duration elapsedTimeMaintenance = Duration.zero;

  DateTime? startMaintenanceDate;
  void startMaintenanceTimer() {
    timer?.cancel();
    elapsedTimeMaintenance = Duration.zero;
    startMaintenanceDate = AppConstants.stopModel?.startTime;
    elapsedTimeMaintenance+=DateTime.now().difference(startMaintenanceDate!);
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      elapsedTimeMaintenance += Duration(seconds: 1);
      emit(UpdateMaintenanceTimerSuccess());
    });
  }

}
