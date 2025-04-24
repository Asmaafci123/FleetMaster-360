abstract class MalFunctionsStates {}

class InitialMalFunctionsState extends MalFunctionsStates{}

class GetMalFunctionsLoading extends MalFunctionsStates{}

class GetMalFunctionsSuccess extends MalFunctionsStates{}

class GetMalFunctionsFail extends MalFunctionsStates{
  final String? message;

  GetMalFunctionsFail(this.message);
}



class GetTruckMaintenanceResultLoading extends MalFunctionsStates{}

class GetTruckMaintenanceResultSuccess extends MalFunctionsStates{
  final String? message;

  GetTruckMaintenanceResultSuccess(this.message);
}

class GetTruckMaintenanceResultFail extends MalFunctionsStates{
  final String? message;

  GetTruckMaintenanceResultFail(this.message);
}