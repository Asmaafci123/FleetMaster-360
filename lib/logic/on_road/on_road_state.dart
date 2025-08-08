import 'package:fms/data/models/responses/get_fuel_data_response/get_fuel_data_response.dart';
import 'package:fms/data/models/responses/get_stop_options_response/get_stop_options_response.dart';
import 'package:fms/data/models/responses/send_fuel_data_response/send_fuel_data_response.dart';
import 'package:fms/data/models/responses/send_start_time_response/send_start_time_response.dart';

import '../../data/models/responses/get_maintenance_data_reponse/get_maintenance_data_response.dart';
import '../../data/models/responses/send_stop_end_time_response/send_stop_end_time_response.dart';

abstract class OnRoadStates {}

class InitialOnRoadState extends OnRoadStates {}

class GetAllRisksLoading extends OnRoadStates {}

class GetAllRisksSuccess extends OnRoadStates {}

class GetAllRisksFail extends OnRoadStates {
  final String? message;

  GetAllRisksFail(this.message);
}

class ChangeSelectedIndexSuccess extends OnRoadStates {}

class ChangeSelectedStopOptionSuccess extends OnRoadStates {}

class StopTimerSuccess extends OnRoadStates {}

class UpdateStopTimerSuccess extends OnRoadStates {}
class UpdateMaintenanceTimerSuccess extends OnRoadStates {}
class OnRoadBreakdownReasonUpdated extends OnRoadStates {}

class OnRoadBreakdownSolutionUpdated extends OnRoadStates {}

class OnRoadBreakdownStarted extends OnRoadStates {}

class OnRoadBreakdownEnded extends OnRoadStates {}

class OnRoadBreakdownTimerUpdated extends OnRoadStates {}

class OnRoadBreakdownDurationUpdated extends OnRoadStates {}

class GetStopOptionsLoading extends OnRoadStates {}

class GetStopOptionsSuccess extends OnRoadStates {

  final GetStopOptionsResponseModel? getStopOptionsResponseModel;
  GetStopOptionsSuccess(this.getStopOptionsResponseModel);
}

class GetStopOptionsFail extends OnRoadStates {
  final String? message;

  GetStopOptionsFail(this.message);
}

class SendStopDataLoading extends OnRoadStates {}

class SendStopDataSuccess extends OnRoadStates {}

class SendStopDataFail extends OnRoadStates {
  final String? message;

  SendStopDataFail(this.message);
}

class GetFuelDataLoading extends OnRoadStates {}

class GetFuelDataSuccess extends OnRoadStates {
  final  GetFuelDataResponse? getFuelDataResponse;
  GetFuelDataSuccess(this.getFuelDataResponse);
}

class GetFuelDataFail extends OnRoadStates {
  final String? message;

  GetFuelDataFail(this.message);
}
class ChangeSelectedGasStationSuccess extends OnRoadStates {}

class ChangeSelectedCashPaymentMethodSuccess extends OnRoadStates {}


class SendFuelDataLoading extends OnRoadStates {}

class SendFuelDataSuccess extends OnRoadStates {
  final SendFuelDataResponse? sendFuelDataResponse;
  SendFuelDataSuccess(this.sendFuelDataResponse);
}

class SendFuelDataFail extends OnRoadStates {
  final String? message;

  SendFuelDataFail(this.message);
}

class SelectImagesNumberOfKilometersSuccess extends OnRoadStates {}



class SendStopStartTimeLoading extends OnRoadStates {}

class SendStopStartTimeSuccess extends OnRoadStates {
  final SendStartTimeResponse? sendStartTimeResponse;
  SendStopStartTimeSuccess(this.sendStartTimeResponse);
}

class SendStopStartTimeFail extends OnRoadStates {
  final String? message;

  SendStopStartTimeFail(this.message);
}


class GetMaintenanceDataLoading extends OnRoadStates {}

class GetMaintenanceDataSuccess extends OnRoadStates {
  final GetMaintenanceDataResponse? getMaintenanceDataResponse;

  GetMaintenanceDataSuccess(this.getMaintenanceDataResponse);
}

class GetMaintenanceDataFail extends OnRoadStates {
  final String? message;

  GetMaintenanceDataFail(this.message);
}


class ChangeSelectedCauseOfTruckFailureSuccess extends OnRoadStates {}

class ChangeSelectedResponsibleOptionsSuccess extends OnRoadStates {}

class ShowStopBarSuccess extends OnRoadStates {}

class ChangeSelectedWayToDealWithTruckBreakdownsSuccess extends OnRoadStates {}


class SendStopEndTimeLoading extends OnRoadStates {}

class SendStopEndTimeSuccess extends OnRoadStates {
  final SendStopEndTimeResponse? sendStopEndTimeResponse;

  SendStopEndTimeSuccess(this.sendStopEndTimeResponse);
}

class SendStopEndTimeFail extends OnRoadStates {
  final String? message;

  SendStopEndTimeFail(this.message);
}


class SendArrivalDataLoading extends OnRoadStates {}

class SendArrivalDataSuccess extends OnRoadStates {
  final bool? isConverted;
  final bool? isAutomatic;
  SendArrivalDataSuccess(this.isConverted,this.isAutomatic);
}

class SendArrivalDataFail extends OnRoadStates {
  final String? message;
  SendArrivalDataFail(this.message);
}



class LeavePlantLoading extends OnRoadStates {}

class LeavePlantSuccess extends OnRoadStates {
  final bool? isConverted;
  LeavePlantSuccess(this.isConverted);
}

class LeavePlantFail extends OnRoadStates {
  final String? message;
  LeavePlantFail(this.message);
}


class ChangeBodyIndexSuccess extends OnRoadStates {}