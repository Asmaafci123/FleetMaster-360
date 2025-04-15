import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/data/models/precheck_question_model/preCheck_question_model.dart';
import 'package:fms/data/models/sub_trip/sub_trip.dart';
import 'package:fms/data/models/trip_model/trip_model.dart';
import '../../core/constants/app_constants.dart';
import '../../data/repositories/app_rep.dart';
import 'home_states.dart';

class HomeCubit extends Cubit<HomeStates> {
  static HomeCubit get(context) => BlocProvider.of(context);
  final AppRepository appRepository;

  HomeCubit({required this.appRepository}) : super(InitialHomeState());

  List<TripModel> currentTrips=[];
  Future<void> getTrips() async {
    emit(GetTripsLoading());
    final result = await  appRepository.getTrips(
        driverNumber: AppConstants.userNumber.toString() ,
        truckId:  AppConstants.installedTruck?.truckId.toString()??"",
        languageId: AppConstants.languageId??2);
    result.fold((failure) {
      emit(GetTripsFail(failure.message));
    }, (getTripsResponse) {
      currentTrips=getTripsResponse.data.trips;
      AppConstants.userModel=getTripsResponse.data.driver;
      emit(GetTripsSuccess());
    });
  }
SubTripModel? subTripModel;
  Future<void> getSubTripDetails(int tripId) async {
    emit(GetSubTripDetailsLoading());
    final result = await  appRepository.getSubTripDetails(
        userNumber: AppConstants.userNumber.toString() ,
        truckId:  AppConstants.installedTruck?.truckId.toString()??"",
        tripId: tripId,
        languageId: AppConstants.languageId??2);
    result.fold((failure) {
      emit(GetSubTripDetailsFail(failure.message));
    }, (getSubTripDetailsResponse) {
      subTripModel=getSubTripDetailsResponse.data;
      emit(GetSubTripDetailsSuccess());
    });
  }

  List<PreCheckQuestionModel>healthQuestions=[];

  Future<void> getHealthQuestions(int tripId) async {
    emit( GetHealthQuestionsLoading());
    final result = await  appRepository.getHealthQuestions(
        userNumber: AppConstants.userNumber??0,
        truckId:  AppConstants.installedTruck?.truckNumber.toString()??"",
        tripId: tripId,
        languageId: AppConstants.languageId??2);
    result.fold((failure) {
      emit( GetHealthQuestionsFail(failure.message));
    }, (getHealthQuestionsResponse) {
      healthQuestions=getHealthQuestionsResponse.data.preCheckQuestions;
      emit( GetHealthQuestionsSuccess());
    });
  }
}