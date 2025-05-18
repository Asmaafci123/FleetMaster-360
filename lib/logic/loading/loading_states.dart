abstract class LoadingStates {}

class InitialLoadingState extends LoadingStates{}


class SetEmptyStartTimeSuccess extends LoadingStates{
  final DateTime? emptyStartTime;

  SetEmptyStartTimeSuccess(this.emptyStartTime);
}


class SetEmptyEndTimeSuccess extends LoadingStates{
  final DateTime? emptyEndTime;

  SetEmptyEndTimeSuccess(this.emptyEndTime);
}


class SetGrossStartTimeSuccess extends LoadingStates{
  final DateTime? grossStartTime;

  SetGrossStartTimeSuccess(this.grossStartTime);
}


class SetGrossEndTimeSuccess extends LoadingStates{
  final DateTime? grossEndTime;

  SetGrossEndTimeSuccess(this. grossEndTime);
}


class SendLoadingDriverCommentLoading extends LoadingStates{}

class SendLoadingDriverCommentSuccess extends LoadingStates{
  final String? message;

  SendLoadingDriverCommentSuccess(this.message);
}

class SendLoadingDriverCommentFail extends LoadingStates{
  final String? message;

  SendLoadingDriverCommentFail(this.message);
}

class GetWeightInfoLoading extends LoadingStates{}

class GetWeightInfoSuccess extends LoadingStates{
  final String? message;

  GetWeightInfoSuccess(this.message);
}

class GetWeightInfoFail extends LoadingStates{
  final String? message;

  GetWeightInfoFail(this.message);
}

