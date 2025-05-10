abstract class MaintenancePlantStates {}

class InitialMaintenancePlantState extends MaintenancePlantStates{}

class SendMaintenancePlantStartTimeLoading extends MaintenancePlantStates{}

class  SendMaintenancePlantStartTimeSuccess extends MaintenancePlantStates{}

class  SendMaintenancePlantStartTimeFail extends MaintenancePlantStates{
  final String? message;

  SendMaintenancePlantStartTimeFail(this.message);
}


class SendMaintenancePlantEndTimeLoading extends MaintenancePlantStates{}

class  SendMaintenancePlantEndTimeSuccess extends MaintenancePlantStates{}

class  SendMaintenancePlantEndTimeFail extends MaintenancePlantStates{
  final String? message;

  SendMaintenancePlantEndTimeFail(this.message);
}