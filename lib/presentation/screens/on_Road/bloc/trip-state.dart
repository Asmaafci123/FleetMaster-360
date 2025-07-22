
import '../../../../data/models/user_data_model/user_data_model.dart';
import '../../../../data/models/jobsite_list.dart';
import '../../../../data/models/trips_model.dart';

class BaseTripState {
}

class TripSuccessState extends BaseTripState {
  TripsModel trips;
  TripSuccessState({required this.trips});
}

class TripLoadingState extends BaseTripState {}

class TripInitLoading extends BaseTripState {}
class TripFailedState extends BaseTripState {
  final dynamic error;
  TripFailedState(this.error);
}
class TripSaveState extends BaseTripState {}

class TripDoneState extends BaseTripState {
  final bool? isConverted;
  TripDoneState({required this.isConverted});
}

class TripCompletedState extends BaseTripState {
  final UserDataModel userData;
  TripCompletedState({required this.userData});
}

class TripStartState extends BaseTripState {}

class RemoveRiskSaveState extends BaseTripState {
  final bool? isConverted;
  RemoveRiskSaveState({required this.isConverted});
}

class AddRiskSaveState extends BaseTripState {
  final bool? isConverted;
  AddRiskSaveState({required this.isConverted});
}

class GetSupportNumberSuccessState extends BaseTripState {
  final String supportNumber;
  GetSupportNumberSuccessState({required this.supportNumber});
}

class StartShowRiskInfoState extends BaseTripState {
  final bool showInfo;
  StartShowRiskInfoState({required this.showInfo});
}

class GetJobSiteRisksSuccessState  extends BaseTripState {
  JobSiteList jobSiteList;
  GetJobSiteRisksSuccessState({required this.jobSiteList});
}
