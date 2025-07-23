abstract class MaintenancePlantStates {}

class InitialMaintenancePlantState extends MaintenancePlantStates{}

class SendMaintenancePlantStartTimeLoading extends MaintenancePlantStates{}

class  SendMaintenancePlantStartTimeSuccess extends MaintenancePlantStates{}

class  SendMaintenancePlantStartTimeFail extends MaintenancePlantStates{
  final String? message;

  SendMaintenancePlantStartTimeFail(this.message);
}


class SendMaintenancePlantEndTimeLoading extends MaintenancePlantStates{}

class  SendMaintenancePlantEndTimeSuccess extends MaintenancePlantStates{
  final String? maintenanceFeedback;

  SendMaintenancePlantEndTimeSuccess(this.maintenanceFeedback);
}

class  SendMaintenancePlantEndTimeFail extends MaintenancePlantStates{
  final String? message;

  SendMaintenancePlantEndTimeFail(this.message);
}

class  MaintenancePlantTimerStarted extends MaintenancePlantStates{
  final int? seconds;

  MaintenancePlantTimerStarted(this.seconds);

}

class MaintenancePlantTimerUpdated extends MaintenancePlantStates{
  final int? seconds;

  MaintenancePlantTimerUpdated(this.seconds);
}