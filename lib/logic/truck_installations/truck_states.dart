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


class InstallTruckLoading extends TruckStates{}

class InstallTruckSuccess extends TruckStates{}

class InstallTruckFail extends TruckStates{
  final String? message;

  InstallTruckFail(this.message);
}



class LogoutTruckLoading extends TruckStates{}

class LogoutTruckSuccess extends TruckStates{}

class LogoutTruckFail extends TruckStates{
  final String? message;

  LogoutTruckFail(this.message);
}

