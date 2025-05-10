import 'dart:async';

import 'package:flutter/cupertino.dart';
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
  Future<void> getTake5Data() async {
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
      print(
          "#################################################################");
      print(AppConstants.take5dataModel?.locationQtyData);
      print(
          "#################################################################");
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
      emit(GetTake5DataSuccess());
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

  List<String> waysToDealWithOnSiteRisk = [];
  List<OnSiteRiskModel> onSiteRisksBasedOnCategory = [];

  List<String> selectedSolutions = [];

  List<OnSiteRiskModel> selectedRisks = [];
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
    await appRepository.saveTake5Step1Answers(
        answeredTake5QuestionsModel: step1);
    emit(SaveStep1FalseIdsSuccess());
  }

  Timer? _timer;
  bool isAmountValid = false;
  bool isUnloading = false;
  bool showDetails = false;
  int elapsedSeconds = 0;
  String? amountErrorText;

  void onAmountEntered(String value) {
    amountErrorText = null;
    showDetails = false;
    isAmountValid = false;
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
  }

  void startUnloading() {
    if (!isAmountValid) return;

    isUnloading = true;
    showDetails = true; // إظهار التفاصيل مثل التايمر
    elapsedSeconds = 0;

    _timer?.cancel(); // لإعادة التهيئة إذا تم الضغط مرتين
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      elapsedSeconds++;
      emit(UpdateUnloadingTimeState()); // مهم لتحديث الواجهة كل ثانية
    });

    emit(StartUnLoadingSuccess()); // أول Emit لتحديث الحالة
  }

  void saveTake5UnLoading() async {
    emit(SaveTake5UnLoadingLoading());
    _timer?.cancel();
    isUnloading = false;
    var loc = LocationService();
    Position p = await loc.getCurrentLocation();
    int hours = elapsedSeconds ~/ 3600;
    int minutes = elapsedSeconds % 3600 ~/ 60;
    int seconds = elapsedSeconds % 60;
    Take5UnLoadingModel? unLoading = Take5UnLoadingModel(
        receivedQty: double.parse(receivedQtyController.text),
        hours: hours,
        minutes: minutes,
        seconds: seconds,
        lat: p.latitude,
        lng: p.longitude);
    await appRepository.saveTake5UnLoading(take5UnLoadingModel: unLoading);
    emit(SaveTake5UnLoadingSuccess());
  }

  void saveStartTimeStep2() async {
    emit(SaveStep2StartTimeLoading());
    await appRepository.saveTake5Step2StartTime(start: DateTime.now());
    emit(SaveStep2StartTimeSuccess());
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
    print("Step2" * 10);
    print(step2);
    print("Step2" * 10);
    await appRepository.saveTake5Step2Answers(
        answeredTake5QuestionsModel: step2);
    emit(SaveStep2FalseIdsSuccess());
  }

  String? screen;
  Future<void> sendTake5Data() async {
    emit(SendTake5DataLoading());
    LocalDataSource localDataSource = LocalDataSourceImpl();
    AnsweredTake5QuestionsModel? step1 = localDataSource.getTake5Step1FalseId();
    AnsweredTake5QuestionsModel? step2 = localDataSource.getTake5Step2FalseId();
    List<OnSiteRiskModel>? onSiteSelectedRisks =
        localDataSource.getTake5OnSiteRisks();
    Take5UnLoadingModel? unLoading = localDataSource.getTake5UnLoading();
    LocationModel? locationModel = localDataSource.getSelectedLocation();
    final result = await appRepository.sendTake5Data(
        languageId: AppConstants.languageId ?? 2,
        userNumber: AppConstants.userNumber ?? 0,
        token: AppConstants.accessToken,
        tripId: AppConstants.currentSubTrip?.tripId ?? "",
        truckId: AppConstants.installedTruck?.truckId ?? "",
        tripLocationId: locationModel?.tripLocationId ?? 0,
        step1: step1,
        step2: step2,
        onSiteRisks: onSiteSelectedRisks,
        unLoading: unLoading);
    result.fold((failure) {
      emit(SendTake5DataFail(failure.message));
    }, (sendTake5DataResponse) {
      final receivedQty = double.tryParse(receivedQtyController.text) ?? 0.0;
      print("Parent Flag"*10);
      print(sendTake5DataResponse.data?.parentFlag);
      print("Parent Flag"*10);
      print("Sub Trip Flag"*10);
      print(sendTake5DataResponse.data?.subTripFlag);
      print("Sub Trip Flag"*10);
      if (sendTake5DataResponse.data?.parentFlag == true) //راجع للمصنع
      {
        screen = "SplashWidget";
        localDataSource.cachePlantLocation(sendTake5DataResponse.data?.plant);
        AppConstants.plant=sendTake5DataResponse.data?.plant;
        SecureStorage secureStorage = SecureStorageImpl();
        secureStorage.deleteSecureData('current sub trip');
        secureStorage.deleteSecureData('current sub trip');
        AppConstants.currentSubTrip = null;
        AppConstants.currentParentTrip = null;
      } else if (sendTake5DataResponse.data?.parentFlag == false &&
          sendTake5DataResponse.data?.subTripFlag == false) //لسه مخلصش subtrip
      {
        screen = "SplashWidget";
        if (locationModel != null) {
          double? remain = locationModel.remainqty;
          LocationModel updatedLocationModel = LocationModel(
              tripLocationId: locationModel.tripLocationId,
              customerName: locationModel.customerName,
              customerPhoneNumber: locationModel.customerPhoneNumber,
              recipientName: locationModel.recipientName,
              recipientPhoneNumber: locationModel.recipientPhoneNumber,
              status: locationModel.status,
              address: locationModel.address,
              materialType: locationModel.materialType,
              lat: locationModel.lat,
              lng: locationModel.lng,
              qty: locationModel.qty,
              remainqty: remain! - receivedQty);
          localDataSource.cacheSelectedLocation(updatedLocationModel);
          final updatedLocation = updatedLocationModel;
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
          print(AppConstants.currentSubTrip!.toLocations);
        }
      } else if (sendTake5DataResponse.data?.parentFlag == false &&
          sendTake5DataResponse.data?.subTripFlag ==
              true)
      {
        screen = "TripsScreen";
        SecureStorage secureStorage = SecureStorageImpl();
        secureStorage.deleteSecureData('current sub trip');
      }
      falseQuestionsStep1Ids.clear();
      falseQuestionsStep2Ids.clear();
      receivedQtyController.clear();
      emit(SendTake5DataSuccess());
    });
  }

  void saveSelectedLocation(LocationModel? selectedLocation) async {
    emit(SaveSelectedLocationLoading());
    await appRepository.saveSelectedLocation(
        selectedLocation: selectedLocation);
    emit(SaveSelectedLocationSuccess());
  }
}
