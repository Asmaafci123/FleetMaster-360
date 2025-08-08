import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/data/models/notification_model/notification_model.dart';
import 'package:fms/data/models/question_model/question_model.dart';
import 'package:fms/data/models/sub_trip/sub_trip.dart';
import 'package:fms/data/models/trip_model/trip_model.dart';
import 'package:geolocator/geolocator.dart';
import '../../core/constants/app_constants.dart';
import '../../data/repositories/app_rep.dart';
import '../../data/services/location/location.dart';
import 'home_states.dart';

class HomeCubit extends Cubit<HomeStates> {
  static HomeCubit get(context) => BlocProvider.of(context);
  final AppRepository appRepository;

  HomeCubit({required this.appRepository}) : super(InitialHomeState());



  List<NotificationModel>notifications=[];
  Future<void> getNotifications()async
  {
    emit(GetNotificationsLoading());
    final result = await appRepository.getNotification(
        userNumber: AppConstants.userNumber??0,
        truckId: AppConstants.installedTruck?.truckId.toString() ?? "",
        languageId: AppConstants.languageId ?? 2,
        token: AppConstants.accessToken);
    result.fold((failure) {
      emit(GetNotificationsFail(failure.message));
    }, (getNotificationsResponse) {
      notifications =getNotificationsResponse.data;
      emit(GetNotificationsSuccess());
    });

  }
  //List<TripModel> currentTrips = [];
  Future<void> getTrips() async {
    emit(GetTripsLoading());
    final result = await appRepository.getTrips(
        driverNumber: AppConstants.userNumber.toString(),
        truckId: AppConstants.installedTruck?.truckId.toString() ?? "",
        languageId: AppConstants.languageId ?? 2,
    token: AppConstants.accessToken);
    result.fold((failure) {
      emit(GetTripsFail(failure.message));
    }, (getTripsResponse) {
    //  currentTrips = getTripsResponse.data.trips;
      if (getTripsResponse.data.trips.isNotEmpty) {
        AppConstants.currentParentTrip = getTripsResponse.data.trips[0];
      }
      AppConstants.userModel = getTripsResponse.data.driver;
      AppConstants.userUnSeenNotificationCount=getTripsResponse.data.userUnSeenNotificationCount;
      emit(GetTripsSuccess(getTripsResponse));
    });
  }

  void changeNotificationCount(int count) {
    AppConstants.userUnSeenNotificationCount= count;
    emit(NotificationCountChangeSuccess());
  }



  SubTripModel? subTripModel;
  Future<void> getSubTripDetails(int tripId) async {
    emit(GetSubTripDetailsLoading());
    final result = await appRepository.getSubTripDetails(
        userNumber: AppConstants.userNumber.toString(),
        truckId: AppConstants.installedTruck?.truckId.toString() ?? "",
        tripId: tripId,
        languageId: AppConstants.languageId ?? 2,
        token: AppConstants.accessToken);
    result.fold((failure) {
      emit(GetSubTripDetailsFail(failure.message));
    }, (getSubTripDetailsResponse) {
      subTripModel = getSubTripDetailsResponse.data;
      AppConstants.currentSubTrip = subTripModel;
      emit(GetSubTripDetailsSuccess());
    });
  }

  List<QuestionModel>? healthQuestions;
  bool? medicalStatus;
  String? screen;
  List<int> healthFalseQuestionsID = [];
  List answersHealth = [];
  Future<void> startSubTrip() async {
    emit(StartSubTripLoading());
    final result = await appRepository.startSubTip(
        userNumber: AppConstants.userNumber ?? 0,
        truckId: AppConstants.installedTruck?.truckNumber.toString() ?? "",
        tripId: AppConstants.currentSubTrip?.tripId ?? "",
        languageId: AppConstants.languageId ?? 2,
        token: AppConstants.accessToken);
    result.fold((failure) {
      emit(StartSubTripFail(failure.message));
    }, (startSubTripResponse) {
      medicalStatus = startSubTripResponse.data.medicalStatus;
      healthQuestions = startSubTripResponse.data.preCheckQuestions;
      screen = startSubTripResponse.data.screen;
      if (healthQuestions != null) {
        answersHealth = List.filled(healthQuestions!.length, null);
      }
      emit(StartSubTripSuccess(startSubTripResponse));
    });
  }

  void changeHealthAnswerValue(bool value, int index, int questionId) {
    answersHealth[index] = value;
    if (value == false) {
      healthFalseQuestionsID.add(questionId);
    } else {
      healthFalseQuestionsID.remove(questionId);
    }
    emit(ChangeHealthAnswerValueSuccess());
  }

  List<QuestionModel> tools = [];
  List<QuestionModel> firstAidKit = [];
  Future<void> getTools(int tripId) async {
    emit(GetToolsLoading());
    final result = await appRepository.getTools(
        userNumber: AppConstants.userNumber ?? 0,
        truckId: AppConstants.installedTruck?.truckId.toString() ?? "",
        tripId: tripId,
        languageId: AppConstants.languageId ?? 2,
        token: AppConstants.accessToken);
    result.fold((failure) {
      emit(GetToolsFail(failure.message));
    }, (getToolsResponse) {
      for (int i = 0; i < getToolsResponse.data.preCheckQuestions.length; i++) {
        if (getToolsResponse.data.preCheckQuestions[i].questionCategory ==
            "أدوات الأمان و العدة") {
          tools.add(getToolsResponse.data.preCheckQuestions[i]);
        } else {
          firstAidKit.add(getToolsResponse.data.preCheckQuestions[i]);
        }
      }
      emit(GetToolsSuccess(getToolsResponse));
    });
  }

  Future<void> postToolsResult() async {
    emit(PostToolsResultLoading());
    var loc = LocationService();
    await loc.checkPermission();
    Position p = await loc.getCurrentLocation();
    final result = await appRepository.postToolsResult(
        userNumber: AppConstants.userNumber ?? 0,
        truckId: AppConstants.installedTruck?.truckId.toString() ?? "",
        tripId: AppConstants.currentSubTrip?.tripId ?? "",
        date: DateTime.now(),
        category: 2,
        lat: p.latitude,
        lng: p.longitude,
        questionIds: [],
        languageId: AppConstants.languageId ?? 2,
        token: AppConstants.accessToken);
    result.fold((failure) {
      emit(PostToolsResultFail(failure.message));
    }, (postToolsResultResponse) {
      print("####################################");
      print(postToolsResultResponse);
      emit(PostToolsResultSuccess(postToolsResultResponse));
    });
  }

  List<QuestionModel> internalExamination = [];
  List<QuestionModel> externalExamination = [];
  List<QuestionModel> mechanics = [];
  List answersInternal = [];
  List answersExternal = [];
  List answersMechanics = [];
  int answeredInternalCount = 0;
  int answeredExternalCount = 0;
  int answeredMechanicsCount = 0;
  List<int> falseQuestionsID = [];
  List<Color> questionInternalColors = [];
  List<Color> questionExternalColors = [];
  List<Color> questionMechanicsColors = [];
  bool _hasFetched = false;
  Future<void> getPreCheckQuestions() async {
    if (_hasFetched) return;
    _hasFetched = true;
    emit(GetPreCheckQuestionsLoading());
    final result = await appRepository.getPreCheckQuestions(
        userNumber: AppConstants.userNumber ?? 0,
        truckId: AppConstants.installedTruck?.truckId.toString() ?? "",
        tripId: AppConstants.currentSubTrip?.tripId ?? "",
        languageId: AppConstants.languageId ?? 2,
        token: AppConstants.accessToken);
    result.fold((failure) {
      emit(GetPreCheckQuestionsFail(failure.message));
    }, (getPreCheckQuestionsResponse) {
      for (int i = 0;
          i < getPreCheckQuestionsResponse.data.preCheckQuestions.length;
          i++) {
        if (getPreCheckQuestionsResponse
                .data.preCheckQuestions[i].questionCategory ==
            "فحص خارجى") {
          externalExamination
              .add(getPreCheckQuestionsResponse.data.preCheckQuestions[i]);
          questionExternalColors.add(Colors.black);
        } else if (getPreCheckQuestionsResponse
                .data.preCheckQuestions[i].questionCategory ==
            "فحص داخلى") {
          internalExamination
              .add(getPreCheckQuestionsResponse.data.preCheckQuestions[i]);
          questionInternalColors.add(Colors.black);
        } else {
          mechanics.add(getPreCheckQuestionsResponse.data.preCheckQuestions[i]);
          questionMechanicsColors.add(Colors.black);
        }
      }
      answersExternal = List.filled(externalExamination.length, null);
      answersInternal = List.filled(internalExamination.length, null);
      answersMechanics = List.filled(mechanics.length, null);
      emit(GetPreCheckQuestionsSuccess());
    });
  }

  void changeColors(List<int> indexes, int cat) {
    if (cat == 0) {
      for (int i = 0; i < questionInternalColors.length; i++) {
        for (int j = 0; j < indexes.length; j++) {
          if (i == indexes[j]) {
            questionInternalColors[i] = AppColors.redColor;
            break;
          }
        }
      }
    } else if (cat == 1) {
      for (int i = 0; i < questionExternalColors.length; i++) {
        for (int j = 0; j < indexes.length; j++) {
          if (i == indexes[j]) {
            questionExternalColors[i] = AppColors.redColor;
            break;
          }
        }
      }
    } else {
      for (int i = 0; i < questionMechanicsColors.length; i++) {
        for (int j = 0; j < indexes.length; j++) {
          if (i == indexes[j]) {
            questionMechanicsColors[i] = AppColors.redColor;
            break;
          }
        }
      }
    }
    emit(ChangeColorSuccess());
  }
  bool isProcessing = false;
  void changeAnswerValue(int cat, bool value, int index, int questionId)  async{
    if (isProcessing) return;
    if (cat == 0 && answersInternal[index] == value) return;
    if (cat == 1 && answersExternal[index] == value) return;
    if (cat == 2 && answersMechanics[index] == value) return;
    isProcessing = true;
    if (cat == 0) {
      if (answersInternal[index] == null) {
        answeredInternalCount++;
      }
      answersInternal[index] = value;
      questionInternalColors[index] = Colors.black;
    } else if (cat == 1) {
      if (answersExternal[index] == null) {
        answeredExternalCount++;
      }
      answersExternal[index] = value;
      questionExternalColors[index] = Colors.black;
    } else {
      if (answersMechanics[index] == null) {
        answeredMechanicsCount++;
      }
      answersMechanics[index] = value;
      questionMechanicsColors[index] = Colors.black;
    }
    if (value == false) {
      if (!falseQuestionsID.contains(questionId)) {
        falseQuestionsID.add(questionId);
      }
    } else {
      falseQuestionsID.remove(questionId);
    }
    emit(ChangeAnswerValueSuccess());
    await Future.delayed(Duration(milliseconds: 500));
    isProcessing = false;
  }

  Future<void> postPreCheckResult() async {
    emit(PostPreCheckResultLoading());
    var loc = LocationService();
    await loc.checkPermission();
    Position p = await loc.getCurrentLocation();
    final result = await appRepository.postPreCheckResult(
        userNumber: AppConstants.userNumber ?? 0,
        truckId: AppConstants.installedTruck?.truckId.toString() ?? "",
        tripId: AppConstants.currentSubTrip?.tripId ?? "",
        date: DateTime.now(),
        category: 3,
        lat: p.latitude,
        lng: p.longitude,
        questionIds: falseQuestionsID,
        languageId: AppConstants.languageId ?? 2,
        token: AppConstants.accessToken);
    result.fold((failure) {
      emit(PostPreCheckResultFail(failure.message));
    }, (postPreCheckResultResponse) {
      emit(PostPreCheckResultSuccess(postPreCheckResultResponse));
    });
  }

  Future<void> postHealthResult() async {
    emit(PostHealthResultLoading());
    var loc = LocationService();
    await loc.checkPermission();
    Position p = await loc.getCurrentLocation();
    final result = await appRepository.postHealthResult(
        userNumber: AppConstants.userNumber ?? 0,
        truckId: AppConstants.installedTruck?.truckId.toString() ?? "",
        tripId: AppConstants.currentSubTrip?.tripId ?? "",
        date: DateTime.now(),
        category: 1,
        lat: p.latitude,
        lng: p.longitude,
        questionIds: healthFalseQuestionsID,
        languageId: AppConstants.languageId ?? 2,
        token: AppConstants.accessToken);
    result.fold((failure) {
      emit(PostHealthResultFail(failure.message));
    }, (postHealthResultResponse) {
      emit(PostHealthResultSuccess(postHealthResultResponse));
    });
  }

  int nextWidget = 0;
  void chaneNextWidget() {
    if(firstAidKit.isNotEmpty)
      {
        nextWidget=1;
      }
    emit(ChaneNextWidgetSuccess(nextWidget));
  }
}
