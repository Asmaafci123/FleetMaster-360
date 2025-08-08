import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/data/data_sources/local_data_source.dart';
import 'package:fms/data/data_sources/secure_storage.dart';
import 'package:fms/data/models/answered_take5_questions/answered_take5_questions.dart';
import 'package:fms/data/models/location_model/location_model.dart';
import 'package:fms/data/models/onsite_risk_model/onsite_risk_model.dart';
import 'package:fms/data/models/question_model/question_model.dart';
import 'package:fms/data/models/un_loading_model/un_loading_model.dart';
import 'package:fms/logic/take5/take5_state.dart';
import 'package:geolocator/geolocator.dart';
import '../../core/constants/app_constants.dart';
import '../../data/repositories/app_rep.dart';
import '../../data/services/location/location.dart';

class Take5Cubit extends Cubit<Take5States> {
  static Take5Cubit get(context) => BlocProvider.of(context);
  final AppRepository appRepository;

  Take5Cubit({required this.appRepository}) : super(InitialTake5State());
  String? selectedCategory;
  OnSiteRiskModel? selectedRisk;
  List<OnSiteRiskModel> onsiteRisks = [];
  List<QuestionModel> step1 = [];
  List<QuestionModel> step2 = [];
  List step1Answer = [];
  List step2Answer = [];
  List<String> onsiteRisksCategories = [];
  TextEditingController receivedQtyController = TextEditingController();
  List<String> waysToDealWithOnSiteRisk = [];
  List<OnSiteRiskModel> onSiteRisksBasedOnCategory = [];

  List<String> selectedSolutions = [];

  List<OnSiteRiskModel> selectedRisks = [];
  Future<void> getTake5Data() async {
    step1 = [];
    step2 = [];
    step1Answer = [];
    step2Answer = [];
    onsiteRisksCategories = [];
    onsiteRisks = [];
    selectedCategory = null;
    selectedRisk = null;
    waysToDealWithOnSiteRisk = [];
    onSiteRisksBasedOnCategory = [];
    selectedSolutions = [];
    selectedRisks = [];
    emit(GetTake5DataLoading());
    LocalDataSource localDataSource = LocalDataSourceImpl();
    LocationModel? locationModel = localDataSource.getSelectedLocation();
    final result = await appRepository.getTake5Data(
        languageId: AppConstants.languageId ?? 2,
        userNumber: AppConstants.userNumber ?? 0,
        token: AppConstants.accessToken,
        tripId: AppConstants.currentSubTrip?.tripId ?? "",
        truckId: AppConstants.installedTruck?.truckId ?? "",
        tripLocationId: locationModel?.tripLocationId ?? 0);
    result.fold((failure) {
      emit(GetTake5DataFail(failure.message));
    }, (getTake5DataResponse) {
      AppConstants.take5dataModel = getTake5DataResponse.data;
      step1 = getTake5DataResponse.data?.stepOne ?? [];
      step2 = getTake5DataResponse.data?.stepTwo ?? [];
      onsiteRisks = getTake5DataResponse.data?.onSiteRisks ?? [];
      step1Answer = List.filled(step1.length, null);
      step2Answer = List.filled(step2.length, null);
      onsiteRisksCategories = [];
      for (int i = 0; i < onsiteRisks.length; i++) {
        if (!onsiteRisksCategories.contains(onsiteRisks[i].category)) {
          onsiteRisksCategories.add(onsiteRisks[i].category);
        }
      }
      emit(GetTake5DataSuccess(getTake5DataResponse));
    });
  }

  List<QuestionModel> falseQuestionsStep1 = [];
  List<int> falseQuestionsStep1Ids = [];

  List<QuestionModel> falseQuestionsStep2 = [];
  List<int> falseQuestionsStep2Ids = [];
  void changeAnswerValue(
      int cat, bool value, int index, QuestionModel question) {
    if (cat == 0) {
      step1Answer[index] = value;
      if (value == false) {
        if (!falseQuestionsStep1Ids.contains(question.questionId)) {
          falseQuestionsStep1Ids.add(question.questionId ?? 0);
        }
        if (!falseQuestionsStep1.contains(question)) {
          falseQuestionsStep1.add(question);
        }
      } else {
        falseQuestionsStep1
            .removeWhere((q) => q.questionId == question.questionId);
        falseQuestionsStep1Ids.remove(question.questionId);
      }
    } else if (cat == 1) {
      step2Answer[index] = value;
      if (value == false) {
        if (!falseQuestionsStep2Ids.contains(question.questionId)) {
          falseQuestionsStep2Ids.add(question.questionId ?? 0);
        }
        if (!falseQuestionsStep2.contains(question)) {
          falseQuestionsStep2.add(question);
        }
      } else {
        falseQuestionsStep2
            .removeWhere((q) => q.questionId == question.questionId);
        falseQuestionsStep2Ids.remove(question.questionId);
      }
    }
    emit(ChangeAnswerSuccess());
  }

  void saveStartTimeStep1() async {
    emit(SaveStep1StartTimeLoading());
    await appRepository.saveTake5Step1StartTime(start: DateTime.now());
    emit(SaveStep1StartTimeSuccess());
  }

  void addRisk() {
    if (selectedRisk != null && selectedSolutions.isNotEmpty) {
      final riskToAdd = OnSiteRiskModel(
        id: selectedRisk!.id,
        name: selectedRisk!.name,
        category: selectedRisk!.category,
        waysToDealWithOnSiteRisk:
            List<String>.from(selectedSolutions), // نسخة جديدة
      );
      selectedRisks.add(riskToAdd);
      selectedRisk = null;
      selectedCategory = null;
      selectedSolutions.clear();
    }
    emit(AddSiteRiskSuccess());
  }

  void removeRisk(int index) {
    selectedRisks.removeAt(index);
    emit(RemoveSiteRiskSuccess());
  }

  void changeSelectedRiskCategory(String? value) {
    selectedCategory = value;
    selectedRisk = null;
    selectedSolutions.clear();
    onSiteRisksBasedOnCategory.clear();
    for (int i = 0; i < onsiteRisks.length; i++) {
      if (onsiteRisks[i].category == value) {
        onSiteRisksBasedOnCategory.add(onsiteRisks[i]);
      }
    }
    emit(ChangeOnSiteRiskCategorySuccess());
  }

  void changeSelectedRisk(OnSiteRiskModel? value) {
    selectedRisk = value;
    selectedSolutions.clear();
    emit(ChangeOnSiteRiskSuccess());
  }

  void saveTake5OnSiteRisks() async {
    emit(SaveTake5OnSiteRisksLoading());
    await appRepository.saveTake5OnSiteRisks(onSiteRisks: selectedRisks);
    emit(SaveTake5OnSiteRisksSuccess());
  }

  bool returnQty = false;

  void changeReturnQty(bool value) {
    returnQty = value;
    emit(ChangeReturnQtyFlagSuccess());
  }

  bool isLocationFinished(double receivedQty) {
    if (returnQty) {
      return true;
    } else if (receivedQty ==
        AppConstants.take5dataModel?.locationQtyData?.remainingQty) {
      return true;
    } else {
      return false;
    }
  }

  void saveStep1FalseIds() async {
    emit(SaveStep1FalseIdsLoading());
    var loc = LocationService();
    Position p = await loc.getCurrentLocation();
    LocalDataSource localDataSource = LocalDataSourceImpl();
    DateTime? start = await localDataSource.getTake5Step1StartDateTime();
    AnsweredTake5QuestionsModel step1 = AnsweredTake5QuestionsModel(
        falseIds: falseQuestionsStep1Ids,
        start: start,
        end: DateTime.now(),
        lat: p.latitude,
        lng: p.longitude);
    final result = await appRepository.saveTake5Step1Answers(
        answeredTake5QuestionsModel: step1);
    result.fold((failure) {
      emit(SaveStep1FalseIdsFail(failure.message));
    }, (saveStep1FalseIdsResponse) {
      String screen = saveStep1FalseIdsResponse;
      emit(SaveStep1FalseIdsSuccess(screen));
    });
  }

  Timer? _timer;
  bool isAmountValid = false;
  bool isUnloading = false;
  bool showDetails = false;
  String? amountErrorText;
  Timer? _debounce;
  void onAmountEntered(String value) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      amountErrorText = null;
      showDetails = false;
      isAmountValid = false;
      isUnloading = false;
      if (value.isNotEmpty) {
        try {
          double enteredQty = double.parse(value);
          double? availableQty =
              AppConstants.take5dataModel?.locationQtyData?.remainingQty;

          if (availableQty != null) {
            if (enteredQty <= 0) {
              amountErrorText = 'الكمية يجب أن تكون أكبر من 0';
            } else if (enteredQty > availableQty) {
              amountErrorText =
                  'الكمية المدخلة أكبر من المتاحة (${availableQty.toString()}) طن ';
            } else {
              showDetails = true;
              isAmountValid = true;
            }
          }
        } catch (e) {
          amountErrorText = 'يرجى إدخال رقم صحيح';
        }
      }
      emit(OnAmountEnteredSuccess());
    });
  }

  Timer? timer;
  Duration elapsedTimeLoadingUnLoading = Duration.zero;

  DateTime? startLoadingUnLoadingDate;

  Future<void> startTake5Operation() async {
    LocalDataSource localDataSource = LocalDataSourceImpl();
    if (AppConstants.loadingUnLoadingDateTime == null) {
      localDataSource.cacheLoadingUnLoadingStartTime(DateTime.now());
      AppConstants.loadingUnLoadingDateTime =
          await localDataSource.getLoadingUnLoadingStartTime();
    }
    isUnloading = true;
    showDetails = true;
    _timer?.cancel();
    elapsedTimeLoadingUnLoading = Duration.zero;
    startLoadingUnLoadingDate = AppConstants.loadingUnLoadingDateTime;
    elapsedTimeLoadingUnLoading +=
        DateTime.now().difference(startLoadingUnLoadingDate!);
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      elapsedTimeLoadingUnLoading += Duration(seconds: 1);
      emit(UpdateTake5OperationTimeState());
    });
    emit(StartTake5OperationSuccess());
  }

  void restoreTake5Timer() {
    if (AppConstants.loadingUnLoadingDateTime != null) {
      isUnloading = true;
      showDetails = true;
      _timer?.cancel();
      startLoadingUnLoadingDate = AppConstants.loadingUnLoadingDateTime;
      elapsedTimeLoadingUnLoading =
          DateTime.now().difference(startLoadingUnLoadingDate!);
      _timer = Timer.periodic(Duration(seconds: 1), (timer) {
        elapsedTimeLoadingUnLoading += Duration(seconds: 1);
        emit(UpdateTake5OperationTimeState());
      });
    }
  }

  void saveTake5StartOperation() async {
    emit(SaveTake5StartOperationLoading());
    var loc = LocationService();
    Position p = await loc.getCurrentLocation();
    int hours = elapsedTimeLoadingUnLoading.inSeconds ~/ 3600;
    int minutes = elapsedTimeLoadingUnLoading.inSeconds % 3600 ~/ 60;
    int seconds = elapsedTimeLoadingUnLoading.inSeconds % 60;
    Take5OperationModel? startOperation = Take5OperationModel(
      receivedQty: AppConstants.currentSubTrip?.tripType == 3
          ? 0
          : double.parse(receivedQtyController.text),
      hours: hours,
      minutes: minutes,
      seconds: seconds,
      lat: p.latitude,
      lng: p.longitude,
      locationStatus: AppConstants.currentSubTrip!.tripType == 1
          ? isLocationFinished(double.parse(receivedQtyController.text))
          : true,
      dateTime: DateTime.now(),
    );
    await appRepository.saveTake5StartOperation(
        take5StartOperationModel: startOperation);
    emit(SaveTake5StartOperationSuccess());
  }

  void saveTake5EndOperation() async {
    emit(SaveTake5EndOperationLoading());
    _timer?.cancel();
    isUnloading = false;
    var loc = LocationService();
    Position p = await loc.getCurrentLocation();
    int hours = elapsedTimeLoadingUnLoading.inSeconds ~/ 3600;
    int minutes = elapsedTimeLoadingUnLoading.inSeconds % 3600 ~/ 60;
    int seconds = elapsedTimeLoadingUnLoading.inSeconds % 60;
    LocalDataSource localDataSource = LocalDataSourceImpl();
    Take5OperationModel? startOperationModel =
        localDataSource.getTake5StartOperation();
    Take5OperationModel? take5EndOperation = Take5OperationModel(
      receivedQty: AppConstants.currentSubTrip?.tripType == 3
          ? 0
          : startOperationModel?.receivedQty,
      hours: hours,
      minutes: minutes,
      seconds: seconds,
      lat: p.latitude,
      lng: p.longitude,
      locationStatus: AppConstants.currentSubTrip!.tripType == 1
          ? startOperationModel?.locationStatus
          : true,
      dateTime: DateTime.now(),
    );
    await appRepository.saveTake5EndOperation(
        take5EndOperationModel: take5EndOperation);
    step2Answer = List.filled(step2.length, null);
    emit(SaveTake5EndOperationSuccess());
  }

  void saveStartTimeStep2() async {
    emit(SaveStep2StartTimeLoading());
    int hours = elapsedTimeLoadingUnLoading.inSeconds ~/ 3600;
    int minutes = elapsedTimeLoadingUnLoading.inSeconds % 3600 ~/ 60;
    int seconds = elapsedTimeLoadingUnLoading.inSeconds % 60;
    LocalDataSource localDataSource = LocalDataSourceImpl();
    Take5OperationModel? unLoading = localDataSource.getTake5EndOperation();
    await appRepository.saveTake5Step2StartTime(
      start: DateTime.now(),
      hours: hours,
      minutes: minutes,
      seconds: seconds,
      finalQuantity: AppConstants.currentSubTrip?.tripType == 3
          ? 0
          : unLoading?.receivedQty,
    );
    step2Answer = List.filled(step2.length, null);
    emit(SaveStep2StartTimeSuccess());
  }

  void initialStep2Answers(List step2AnswerInitial) {
    step2Answer = step2AnswerInitial;
  }

  void saveStep2FalseIds() async {
    emit(SaveStep2FalseIdsLoading());
    var loc = LocationService();
    Position p = await loc.getCurrentLocation();
    LocalDataSource localDataSource = LocalDataSourceImpl();
    DateTime? start = await localDataSource.getTake5Step2StartDateTime();
    AnsweredTake5QuestionsModel step2 = AnsweredTake5QuestionsModel(
        falseIds: falseQuestionsStep2Ids,
        start: start,
        end: DateTime.now(),
        lat: p.latitude,
        lng: p.longitude);
    await appRepository.saveTake5Step2Answers(
        answeredTake5QuestionsModel: step2);
    emit(SaveStep2FalseIdsSuccess());
  }

  Future<double?> calculateDistanceToPlant() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    Position currentPosition = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    double currentLat = currentPosition.latitude;
    double currentLng = currentPosition.longitude;

    double? plantLat = AppConstants.plant?.lat;
    double? plantLng = AppConstants.plant?.lng;

    if (plantLat != null && plantLng != null) {
      double distanceInMeters = Geolocator.distanceBetween(
        currentLat,
        currentLng,
        plantLat,
        plantLng,
      );

      return distanceInMeters;
    } else {
      return double.infinity;
    }
  }
  bool hasSentStage2Data = false;
  String? screen;
  Future<void> sendTake5Data({required int stage}) async {
    emit(SendTake5DataLoading());
    LocalDataSource localDataSource = LocalDataSourceImpl();
    AnsweredTake5QuestionsModel? step1 = localDataSource.getTake5Step1FalseId();
    AnsweredTake5QuestionsModel? step2 = localDataSource.getTake5Step2FalseId();
    List<OnSiteRiskModel>? onSiteSelectedRisks =
        localDataSource.getTake5OnSiteRisks();
    Take5OperationModel? startOperation =
        localDataSource.getTake5StartOperation();
    Take5OperationModel? endOperation = localDataSource.getTake5EndOperation();
    LocationModel? locationModel = localDataSource.getSelectedLocation();
    final result = await appRepository.sendTake5Data(
        languageId: AppConstants.languageId ?? 2,
        userNumber: AppConstants.userNumber ?? 0,
        token: AppConstants.accessToken,
        tripId: AppConstants.currentSubTrip?.tripId ?? "",
        truckId: AppConstants.installedTruck?.truckId ?? "",
        tripLocationId: locationModel?.tripLocationId ?? 0,
        stage: stage,
        step1: step1,
        step2: step2,
        onSiteRisks: onSiteSelectedRisks,
        startOperation: startOperation,
        endOperation: endOperation);
    result.fold((failure) {
      emit(SendTake5DataFail(failure.message));
    }, (sendTake5DataResponse) async {
      _timer?.cancel();
      final receivedQty = endOperation?.receivedQty ?? 0;
      if (sendTake5DataResponse.data?.parentFlag == true) {
        double? distance = await calculateDistanceToPlant();
        if (distance! < 1000) {
          screen = "FuelScreen";
        } else {
          localDataSource.cachePlantLocation(sendTake5DataResponse.data?.plant);
          AppConstants.plant = sendTake5DataResponse.data?.plant;
          screen = "SplashWidget";
        }
      } else if (sendTake5DataResponse.data?.parentFlag == false &&
          sendTake5DataResponse.data?.subTripFlag == false) {
        screen = "SplashWidget";
        if (locationModel != null) {
          double? remain = locationModel.remainqty;
          LocationModel updatedLocationModel = LocationModel(
              tripLocationId: locationModel.tripLocationId,
              customerName: locationModel.customerName,
              customerPhoneNumber: locationModel.customerPhoneNumber,
              recipientName: locationModel.recipientName,
              recipientPhoneNumber: locationModel.recipientPhoneNumber,
              locationStatus: !(endOperation?.locationStatus ?? false),
              address: locationModel.address,
              materialType: locationModel.materialType,
              lat: locationModel.lat,
              lng: locationModel.lng,
              qty: locationModel.qty,
              locationType: locationModel.locationType,
              remainqty: returnQty
                  ? 0
                  : (stage == 3
                      ? remain! - receivedQty
                      : remain!),
              arrivalFlag: locationModel.arrivalFlag
              );
          localDataSource.cacheSelectedLocation(updatedLocationModel);
          final updatedLocation = updatedLocationModel;
          if (updatedLocation.locationType == 1) {
            final currentList = AppConstants.currentSubTrip!.fromLocations!;
            final modifiableList = currentList.toList();
            for (int i = 0; i < modifiableList.length; i++) {
              if (modifiableList[i].tripLocationId ==
                  updatedLocation.tripLocationId) {
                modifiableList[i] = updatedLocation;
                break;
              }
            }
            AppConstants.currentSubTrip = AppConstants.currentSubTrip!.copyWith(
              fromLocations: modifiableList,
            );
          } else {
            final currentList = AppConstants.currentSubTrip!.toLocations!;
            final modifiableList = currentList.toList();
            for (int i = 0; i < modifiableList.length; i++) {
              if (modifiableList[i].tripLocationId ==
                  updatedLocation.tripLocationId) {
                modifiableList[i] = updatedLocation;
                break;
              }
            }
            AppConstants.currentSubTrip = AppConstants.currentSubTrip!.copyWith(
              toLocations: modifiableList,
            );
          }
          //علشان انا عدلت على to/from locations in current sub trip
          final secureStorage = SecureStorageImpl();
          secureStorage.writeSecureData('current sub trip',
              jsonEncode(AppConstants.currentSubTrip!.toJson()));
        }
      } else if (sendTake5DataResponse.data?.parentFlag == false &&
          sendTake5DataResponse.data?.subTripFlag == true) {
        screen = "TripsScreen";
        // SecureStorage secureStorage = SecureStorageImpl();
        // secureStorage.deleteSecureData('current sub trip');
      }
      if(stage==2)
        {
          hasSentStage2Data = true;
          emit(SendTake5DataStage2Success(sendTake5DataResponse));
          return;
        }
      if (stage == 4) {
        falseQuestionsStep1Ids.clear();
        falseQuestionsStep2Ids.clear();
        receivedQtyController.clear();
        returnQty = false;
        hasSentStage2Data=false;
        AppConstants.loadingUnLoadingDateTime = null;
      }
      emit(SendTake5DataSuccess(sendTake5DataResponse,stage,screen));
    });
  }

  void saveSelectedLocation(LocationModel? selectedLocation) async {
    emit(SaveSelectedLocationLoading());
    await appRepository.saveSelectedLocation(
        selectedLocation: selectedLocation);
    emit(SaveSelectedLocationSuccess());
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
