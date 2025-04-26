abstract class OnRoadStates {}

class InitialOnRoadState extends OnRoadStates{}

class GetAllRisksLoading extends OnRoadStates{}

class GetAllRisksSuccess extends OnRoadStates{}

class GetAllRisksFail extends OnRoadStates{
  final String? message;

  GetAllRisksFail(this.message);
}

class ChangeSelectedIndexSuccess extends OnRoadStates{}

class ChangeSelectedStopOptionSuccess extends OnRoadStates{}

class StopTimerSuccess extends OnRoadStates{}

class UpdateStopTimerSuccess extends OnRoadStates{}
class OnRoadBreakdownReasonUpdated extends OnRoadStates{}

class OnRoadBreakdownSolutionUpdated extends OnRoadStates{}
class OnRoadBreakdownStarted extends OnRoadStates{}

class OnRoadBreakdownEnded extends OnRoadStates{}

class OnRoadBreakdownTimerUpdated extends OnRoadStates{}
class OnRoadBreakdownDurationUpdated extends OnRoadStates{}


class GetStopOptionsLoading extends OnRoadStates{}

class GetStopOptionsSuccess extends OnRoadStates{}

class GetStopOptionsFail extends OnRoadStates{
  final String? message;

  GetStopOptionsFail(this.message);
}



