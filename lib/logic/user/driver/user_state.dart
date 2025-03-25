abstract class UserStates {}

class InitialLoginState extends UserStates {}

class ChangePasswordVisibilityState extends UserStates{}


class LoginUserLoading extends UserStates{}

class LoginUserSuccess extends UserStates{}

class LoginUserFail extends UserStates {
  final String? message;

  LoginUserFail(this.message);
}

class GetAssignedTripsLoading extends UserStates{}

class GetAssignedTripsSuccess extends UserStates{}

class GetAssignedTripsFail extends UserStates {
  final String? message;

  GetAssignedTripsFail(this.message);
}


class GetCurrentTripLoading extends UserStates{}

class GetCurrentTripSuccess extends UserStates{}

class GetCurrentTripFail extends UserStates {
  final String? message;

  GetCurrentTripFail(this.message);
}