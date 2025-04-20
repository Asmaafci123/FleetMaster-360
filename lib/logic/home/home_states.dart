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



class GetToolsLoading extends HomeStates{}

class  GetToolsSuccess extends HomeStates{}

class  GetToolsFail extends HomeStates{
  final String? message;

  GetToolsFail(this.message);
}


class PostToolsResultLoading extends HomeStates{}

class PostToolsResultSuccess extends HomeStates{}

class  PostToolsResultFail extends HomeStates{
  final String? message;

  PostToolsResultFail(this.message);
}



class GetPreCheckQuestionsLoading extends HomeStates{}

class  GetPreCheckQuestionsSuccess extends HomeStates{}

class  GetPreCheckQuestionsFail extends HomeStates{
  final String? message;

  GetPreCheckQuestionsFail(this.message);
}

class  ChangeAnswerValueSuccess extends HomeStates{}

class  ChangeColorSuccess extends HomeStates{}