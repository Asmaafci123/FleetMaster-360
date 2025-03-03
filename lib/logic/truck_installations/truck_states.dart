abstract class TruckStates {}

class InitialTruckState extends TruckStates{}

class ChangeCurrentTruckLoading extends TruckStates{}

class ChangeCurrentTruckSuccess extends TruckStates{}

class ChangeCurrentTruckFail extends TruckStates{
  final String? message;

  ChangeCurrentTruckFail(this.message);
}


