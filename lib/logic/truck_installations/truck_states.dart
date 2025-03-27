abstract class TruckStates {}

class InitialTruckState extends TruckStates{}

class ChangeCurrentTruckLoading extends TruckStates{}

class ChangeCurrentTruckSuccess extends TruckStates{}

class ChangeCurrentTruckFail extends TruckStates{
  final String? message;

  ChangeCurrentTruckFail(this.message);
}


class GetTruckCollectionLoading extends TruckStates{}

class GetTruckCollectionSuccess extends TruckStates{}

class GetTruckCollectionFail extends TruckStates{
  final String? message;

  GetTruckCollectionFail(this.message);
}




