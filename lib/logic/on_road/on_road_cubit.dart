import 'dart:async';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/data/data_sources/local_data_source.dart';
import 'package:fms/data/models/cause_of_truck_failure/cause_of_truck_failure.dart';
import 'package:fms/data/models/location_model/location_model.dart';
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
import '../../presentation/screens/on_Road/widgets/failure_widget.dart';
import '../../presentation/screens/on_Road/widgets/fuel.dart';
import '../../presentation/screens/on_Road/widgets/map.dart';
import '../../presentation/screens/on_Road/widgets/stop_widget.dart';
import 'on_road_state.dart';

class OnRoadCubit extends Cubit<OnRoadStates> {
  static OnRoadCubit get(context) => BlocProvider.of(context);
  final AppRepository appRepository;

  OnRoadCubit({required this.appRepository}) : super(InitialOnRoadState());
  TextEditingController serialNumberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  List<RiskModel> allRisks = [];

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
      languageId: AppConstants.languageId ?? 2,
      token: AppConstants.accessToken,
      userNumber: AppConstants.userNumber ?? 0,
      tripId: AppConstants.currentSubTrip?.tripId ?? "",
      truckId: AppConstants.installedTruck?.truckId ?? "",
    ); //delete spaces in password
    result.fold((failure) {
      emit(GetStopOptionsFail(failure.message));
    }, (getStopOptions) {
      stopOptionsDynamic = getStopOptions.data?.stopOptions ?? [];
      emit(GetStopOptionsSuccess(getStopOptions));
    });
  }

  StopOptionModel? selectedStopOption;
  Timer? _timer;
  Duration elapsedTime = Duration.zero;

  DateTime? startStopDate;
  DateTime? endStopTime;

  void changeSelectedStopOption(StopOptionModel option) {
    // _timer?.cancel();
    elapsedTime = Duration.zero;
    selectedStopOption = option;
    emit(ChangeSelectedStopOptionSuccess());
  }

  List<GasStationModel>? gasStations;
  List<CashPaymentMethodModel>? cashPaymentMethods;

  Future<void> getFuelData() async {
    emit(GetFuelDataLoading());
    final result = await appRepository.getFuelData(
        languageId: AppConstants.languageId ?? 2,
        userNumber: AppConstants.userNumber ?? 0,
        token: AppConstants.accessToken);
    result.fold((failure) {
      emit(GetFuelDataFail(failure.message));
    }, (getFuelDataResponse) {
      gasStations = getFuelDataResponse.data.gasStations;
      cashPaymentMethods = getFuelDataResponse.data.cashPaymentMethodModel;
      emit(GetFuelDataSuccess(getFuelDataResponse));
    });
  }

  GasStationModel? selectedGasStation;
  CashPaymentMethodModel? selectedCashPaymentMethodModel;
  void changeSelectedGasStation(GasStationModel gasStation) {
    selectedGasStation = gasStation;
    emit(ChangeSelectedGasStationSuccess());
  }

  void changeSelectedCashPaymentMethod(
      CashPaymentMethodModel cashPaymentMethodModel) {
    selectedCashPaymentMethodModel = cashPaymentMethodModel;
    emit(ChangeSelectedCashPaymentMethodSuccess());
  }

  TextEditingController numberOfKilometersController = TextEditingController();
  TextEditingController doubleFuelQuantityInnLitersController =
      TextEditingController();
  TextEditingController fuelCostController = TextEditingController();
  TextEditingController driverCommentController = TextEditingController();

  List<File> imagesNumberOfKilometers = [];
  List<File> images = [];
  Future<void> pickImages(int index) async {
    final pickedFile =
        await ImagePicker().pickImage(source: ImageSource.camera);
    if (pickedFile != null) {
      if (index == 0) {
        imagesNumberOfKilometers = [File(pickedFile.path)];
      } else {
        images = [File(pickedFile.path)];
      }
      emit(SelectImagesNumberOfKilometersSuccess());
    }
  }

  double parseOrZero(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 0.0;
    }
    return double.tryParse(value) ?? 0.0;
  }

  Future<void> sendFuelData() async {
    emit(SendFuelDataLoading());
    var loc = LocationService();
    Position p = await loc.getCurrentLocation();
    final result = await appRepository.sendFuelData(
        languageId: AppConstants.languageId ?? 2,
        userNumber: AppConstants.userNumber ?? 0,
        token: AppConstants.accessToken,
        gasStationId: selectedGasStation?.id ?? "",
        lat: p.latitude,
        lng: p.longitude,
        tripId: AppConstants.currentSubTrip?.tripId ?? "",
        truckId: AppConstants.installedTruck?.truckId ?? "",
        numberOfKilometers: parseOrZero(numberOfKilometersController.text),
        doubleFuelQuantityInnLiters:
            parseOrZero(doubleFuelQuantityInnLitersController.text),
        fuelCost: parseOrZero(fuelCostController.text),
        cashPaymentMethodId: selectedCashPaymentMethodModel?.id ?? "",
        driverComment: driverCommentController.text,
        images: images,
        numberOfKilometersImages: imagesNumberOfKilometers);
    result.fold((failure) {
      emit(SendFuelDataFail(failure.message));
    }, (sendFuelDataResponse) {
      selectedGasStation = null;
      numberOfKilometersController.clear();
      doubleFuelQuantityInnLitersController.clear();
      fuelCostController.clear();
      selectedCashPaymentMethodModel = null;
      driverCommentController.clear();
      images.clear();
      imagesNumberOfKilometers.clear();
      emit(SendFuelDataSuccess(sendFuelDataResponse));
    });
  }

  List<CauseOfTruckFailureModel> causesOfTruckFailure = [];
  List<WayToDealWithTruckBreakdownsModel> waysToDealWithTruckBreakdowns = [];
  String? selectedResponsible;
  List<String> responsibleOptions = [];
  Future<void> getMaintenanceData() async {
    emit(GetMaintenanceDataLoading());
    final result = await appRepository.getMaintenanceData(
        languageId: AppConstants.languageId ?? 2,
        userNumber: AppConstants.userNumber ?? 0,
        token: AppConstants.accessToken,
        truckId: AppConstants.installedTruck?.truckId ?? "",
        tripId: AppConstants.currentSubTrip?.tripId ?? "");
    result.fold((failure) {
      emit(GetMaintenanceDataFail(failure.message));
    }, (getMaintenanceDataResponse) {
      causesOfTruckFailure =
          getMaintenanceDataResponse.data.causesOfTruckFailure;
      waysToDealWithTruckBreakdowns =
          getMaintenanceDataResponse.data.waysToDealWithTruckBreakdowns;
      responsibleOptions = getMaintenanceDataResponse.data.responsibleOptions;
      emit(GetMaintenanceDataSuccess(getMaintenanceDataResponse));
    });
  }

  bool showStopBar = false;

  void toggleStopBar(bool value) {
    showStopBar = value;
    emit(ShowStopBarSuccess());
  }

  void changeSelectedResponsibleOptions(String? value) {
    selectedResponsible = value;
    emit(ChangeSelectedResponsibleOptionsSuccess());
  }

  CauseOfTruckFailureModel? selectedCauseOfTruckFailure;
  WayToDealWithTruckBreakdownsModel? selectedWayToDealWithTruckBreakdowns;

  void changeSelectedCauseOfTruckFailure(
      CauseOfTruckFailureModel causeOfTruckFailure) {
    selectedCauseOfTruckFailure = causeOfTruckFailure;
    emit(ChangeSelectedCauseOfTruckFailureSuccess());
  }

  void changeSelectedWayToDealWithTruckBreakdowns(
      WayToDealWithTruckBreakdownsModel wayToDealWithTruckBreakdowns) {
    selectedWayToDealWithTruckBreakdowns = wayToDealWithTruckBreakdowns;
    emit(ChangeSelectedWayToDealWithTruckBreakdownsSuccess());
  }

  TextEditingController maintenanceNoteController = TextEditingController();
  Timer? timer;
  Duration elapsedTimeMaintenance = Duration.zero;

  DateTime? startMaintenanceDate;
  void startMaintenanceTimer() {
    timer?.cancel();
    elapsedTimeMaintenance = Duration.zero;
    startMaintenanceDate = AppConstants.stopModel?.startTime;
    elapsedTimeMaintenance += DateTime.now().difference(startMaintenanceDate!);
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      elapsedTimeMaintenance += Duration(seconds: 1);
      emit(UpdateMaintenanceTimerSuccess());
    });
  }

  Future<void> sendStopStartTime(String type) async {
    emit(SendStopStartTimeLoading());
    var loc = LocationService();
    Position p = await loc.getCurrentLocation();
    final result = await appRepository.sendStopStartTime(
        languageId: AppConstants.languageId ?? 2,
        userNumber: AppConstants.userNumber ?? 0,
        token: AppConstants.accessToken,
        lat: p.latitude,
        lng: p.longitude,
        tripId: AppConstants.currentSubTrip?.tripId ?? "",
        truckId: AppConstants.installedTruck?.truckId ?? "",
        driverComment:
            type == "Maintenance" ? maintenanceNoteController.text : "",
        responsibleOption: selectedResponsible ?? "",
        causeOfFailure: type == "Maintenance"
            ? selectedCauseOfTruckFailure?.id ?? ""
            : selectedStopOption?.id ?? "",
        wayOfDeal: type == "Maintenance"
            ? selectedWayToDealWithTruckBreakdowns?.id ?? ""
            : "",
        type: type,
        startTime: DateTime.now());
    result.fold((failure) {
      emit(SendStopStartTimeFail(failure.message));
    }, (sendStopStartTimeResponse) {
      AppConstants.stopModel = sendStopStartTimeResponse.data;
      emit(SendStopStartTimeSuccess(sendStopStartTimeResponse));
    });
  }

  String maintenanceFeedback = "";
  Future<void> sendStopEndTime(String type) async {
    emit(SendStopEndTimeLoading());
    var loc = LocationService();
    Position p = await loc.getCurrentLocation();
    final result = await appRepository.sendStopEndTime(
        languageId: AppConstants.languageId ?? 2,
        userNumber: AppConstants.userNumber ?? 0,
        token: AppConstants.accessToken,
        lat: p.latitude,
        lng: p.longitude,
        tripId: AppConstants.currentSubTrip?.tripId ?? "",
        truckId: AppConstants.installedTruck?.truckId ?? "",
        driverComment: AppConstants.stopModel?.driverComment ?? "",
        responsibleOption: AppConstants.stopModel?.responsibleOption ?? "",
        causeOfFailure: AppConstants.stopModel?.causeOfFailure ?? "",
        wayOfDeal: AppConstants.stopModel?.wayOfDeal ?? "",
        type: type);
    result.fold((failure) {
      emit(SendStopEndTimeFail(failure.message));
    }, (sendStopEndTimeTimeResponse) {
      selectedStopOption = null;
      showStopBar = false;
      if (sendStopEndTimeTimeResponse.data?.maintenanceFeedback !=
              AppStrings.inMaintenance.tr() ||
          sendStopEndTimeTimeResponse.data?.maintenanceFeedback != null ||
          type == "Ban") {
        _timer?.cancel();
        _timer = null;
      }
      emit(SendStopEndTimeSuccess(sendStopEndTimeTimeResponse));
    });
  }

  Future<bool?> sendArrivalData(int arrivedLocation, bool isAutomatic) async {
    emit(SendArrivalDataLoading());
    var loc = LocationService();
    Position p = await loc.getCurrentLocation();
    final result = await appRepository.sendArrivalData(
        userNumber: AppConstants.userNumber ?? 0,
        languageId: AppConstants.languageId ?? 2,
        token: AppConstants.accessToken,
        lat: p.latitude,
        lng: p.longitude,
        truckId: AppConstants.installedTruck?.truckId ?? "",
        parentTrip: AppConstants.currentParentTrip?.tripId ?? "",
        subTrip: AppConstants.currentSubTrip?.tripId ?? "",
        locationId: arrivedLocation,
        dateTime: DateTime.now(),
        isAutomatic: isAutomatic);
    result.fold((failure) {
      emit(SendArrivalDataFail(failure.message));
      return false;
    }, (sendArrivalDataResponse) {
      emit(SendArrivalDataSuccess(sendArrivalDataResponse, isAutomatic));
      return sendArrivalDataResponse;
    });
    return null;
  }

  void leavePlant() async {
    emit(LeavePlantLoading());
    var loc = LocationService();
    Position p = await loc.getCurrentLocation();
    final result = await appRepository.leavePlant(
        userNumber: AppConstants.userNumber ?? 0,
        languageId: AppConstants.languageId ?? 2,
        token: AppConstants.accessToken,
        lat: p.latitude,
        lng: p.longitude,
        truckId: AppConstants.installedTruck?.truckId ?? "",
        tripId: AppConstants.currentSubTrip?.tripId ?? "",
        date: DateTime.now());
    result.fold((failure) {
      emit(LeavePlantFail(failure.message));
    }, (sendLeavePlantResponse) {
      emit(LeavePlantSuccess(sendLeavePlantResponse));
    });
  }

  late final List<Widget> screens = [
    Fuel(),
    FailureWidget(),
    MapWidget(),
    StopWidget()
  ];
  int bodyIndex = 2;
  void changeBodyIndex(int index) {
    bodyIndex = index;
    emit(ChangeBodyIndexSuccess());
  }
}
