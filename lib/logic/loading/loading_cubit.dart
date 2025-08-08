import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import '../../core/constants/app_constants.dart';
import '../../data/repositories/app_rep.dart';
import '../../data/services/location/location.dart';
import 'loading_states.dart';

class LoadingCubit extends Cubit<LoadingStates> {
  static LoadingCubit get(context) => BlocProvider.of(context);
  final AppRepository appRepository;

  LoadingCubit({required this.appRepository})
      : super(InitialLoadingState());



  DateTime? emptyStartTime;
  DateTime? emptyEndTime;
  void setEmptyStartTime(DateTime time) {
    emptyStartTime=time;
    emit(SetEmptyStartTimeSuccess(time));
  }


  double? emptyTruckWeight;
  void setEmptyEndTime(DateTime time,double emptyWeight) {
    emptyEndTime=time;
    emptyTruckWeight=emptyWeight;
    emit(SetEmptyEndTimeSuccess(time));
  }


  DateTime? grossStartTime;
  DateTime? grossEndTime;
  void setGrossStartTime(DateTime time) {
    grossStartTime=time;
    emit(SetGrossStartTimeSuccess(time));
  }


  double? grossTruckWeight;
  void setGrossEndTime(DateTime time,double grossWeight) {
    grossEndTime=time;
    grossTruckWeight=grossWeight;
    emit(SetGrossEndTimeSuccess(time));
  }


  TextEditingController loadingDriverComment=TextEditingController();

  String? nextRoute;
  Future<void>senLoadingDriverCommentToRoad()async
  {
    emit(SendLoadingDriverCommentLoading());
    var loc = LocationService();
    await loc.checkPermission();
    Position p = await loc.getCurrentLocation();
    final result = await appRepository.sendLoadingDriverComment(
        userNumber: AppConstants.userNumber ?? 0,
        truckId: AppConstants.installedTruck?.truckId.toString() ?? "",
        tripId: AppConstants.currentSubTrip?.tripId ?? "",
        loadingDriverComment: loadingDriverComment.text.toString(),
        lat: p.latitude,
        lng: p.longitude,
        languageId: AppConstants.languageId ?? 2,
        token: AppConstants.accessToken);
    result.fold((failure) {
      emit(SendLoadingDriverCommentFail(failure.message));
    }, (sendLoadingDriverCommentResponse) {
      emit(SendLoadingDriverCommentSuccess (sendLoadingDriverCommentResponse));
    });
  }


  Future<void>getWeightInfo()
  async
  {
    emit(GetWeightInfoLoading());
    final result = await appRepository.getWeightInfo(
        userNumber: AppConstants.userNumber ?? 0,
        truckId: AppConstants.installedTruck?.truckId.toString() ?? "",
        tripId: AppConstants.currentSubTrip?.tripId ?? "",
        languageId: AppConstants.languageId ?? 2,
        token: AppConstants.accessToken);
    result.fold((failure) {
      emit(GetWeightInfoFail(failure.message));
    }, (getWeightInfoResponse) {
      emptyStartTime=getWeightInfoResponse.data?.emptyWeight?.startTime;
      emptyEndTime=getWeightInfoResponse.data?.emptyWeight?.endTime;
      grossStartTime=getWeightInfoResponse.data?.grossWeight?.startTime;
      grossEndTime=getWeightInfoResponse.data?.grossWeight?.endTime;
      emptyTruckWeight=getWeightInfoResponse.data?.emptyWeight?.weight;
      grossTruckWeight=getWeightInfoResponse.data?.grossWeight?.weight;
      emit(GetWeightInfoSuccess(nextRoute));
    });
  }
}