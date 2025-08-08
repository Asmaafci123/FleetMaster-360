import 'package:fms/data/models/responses/get_start_sub_trip_response/get_sub_trip_start_response.dart';
import 'package:fms/data/models/responses/get_tools_response/get_tools_response.dart';
import 'package:fms/data/models/responses/get_trips_response/get_trips_response.dart';
import 'package:fms/data/models/responses/post_tools_result_response/post_tools_result_response.dart';

abstract class HomeStates {}

class InitialHomeState extends HomeStates{}

class GetTripsLoading extends HomeStates{}

class GetTripsSuccess extends HomeStates{
  final GetTripsResponseModel? tripsResponseModel;
  GetTripsSuccess(this.tripsResponseModel);
}
class NotificationCountChangeSuccess extends HomeStates{}

class GetTripsFail extends HomeStates{
  final String? message;

  GetTripsFail(this.message);
}

class GetSubTripDetailsLoading extends HomeStates{}

class GetSubTripDetailsSuccess extends HomeStates{}

class GetSubTripDetailsFail extends HomeStates{
  final String? message;

  GetSubTripDetailsFail(this.message);
}


class GetNotificationsLoading extends HomeStates{}

class GetNotificationsSuccess extends HomeStates{}

class GetNotificationsFail extends HomeStates{
  final String? message;
  GetNotificationsFail(this.message);
}



class StartSubTripLoading extends HomeStates{}

class  StartSubTripSuccess extends HomeStates{
  final GetSubTripStartResponse? getSubTripStartResponse;
  StartSubTripSuccess(this.getSubTripStartResponse);
}

class  StartSubTripFail extends HomeStates{
  final String? message;

  StartSubTripFail(this.message);
}


class  ChangeHealthAnswerValueSuccess extends HomeStates{}


class GetToolsLoading extends HomeStates{}

class  GetToolsSuccess extends HomeStates{
  final GetToolsResponseModel? getToolsResponseModel;
  GetToolsSuccess(this.getToolsResponseModel);
}

class  GetToolsFail extends HomeStates{
  final String? message;

  GetToolsFail(this.message);
}


class PostPreCheckResultLoading extends HomeStates{}

class PostPreCheckResultSuccess extends HomeStates{
  final PostToolsResultResponseModel? postToolsResultResponseModel;

  PostPreCheckResultSuccess(this.postToolsResultResponseModel);
}

class  PostPreCheckResultFail extends HomeStates{
  final String? message;

  PostPreCheckResultFail(this.message);
}


class PostToolsResultLoading extends HomeStates{}

class PostToolsResultSuccess extends HomeStates{
  final PostToolsResultResponseModel? postToolsResultResponseModel;
  PostToolsResultSuccess(this.postToolsResultResponseModel);
}

class  PostToolsResultFail extends HomeStates{
  final String? message;

  PostToolsResultFail(this.message);
}


class PostLoadingToolsResultLoading extends HomeStates{}

class PostLoadingToolsResultSuccess extends HomeStates{}

class  PostLoadingToolsResultFail extends HomeStates{
  final String? message;

  PostLoadingToolsResultFail(this.message);
}


class PostHealthResultLoading extends HomeStates{}

class PostHealthResultSuccess extends HomeStates{
  final PostToolsResultResponseModel? postToolsResultResponseModel;

  PostHealthResultSuccess(this.postToolsResultResponseModel);
}

class  PostHealthResultFail extends HomeStates{
  final String? message;

  PostHealthResultFail(this.message);
}

class ChaneNextWidgetSuccess extends HomeStates{
  final int next;

  ChaneNextWidgetSuccess(this.next);
}




class GetPreCheckQuestionsLoading extends HomeStates{}

class  GetPreCheckQuestionsSuccess extends HomeStates{}

class  GetPreCheckQuestionsFail extends HomeStates{
  final String? message;

  GetPreCheckQuestionsFail(this.message);
}

class  ChangeAnswerValueSuccess extends HomeStates{}

class  ChangeColorSuccess extends HomeStates{}