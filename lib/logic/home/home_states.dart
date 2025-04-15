abstract class HomeStates {}

class InitialHomeState extends HomeStates{}

class GetTripsLoading extends HomeStates{}

class GetTripsSuccess extends HomeStates{}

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


class GetHealthQuestionsLoading extends HomeStates{}

class  GetHealthQuestionsSuccess extends HomeStates{}

class  GetHealthQuestionsFail extends HomeStates{
  final String? message;

  GetHealthQuestionsFail(this.message);
}