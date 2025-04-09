abstract class UserStates {}

class InitialAdminLoginState extends UserStates {}

class ChangePasswordVisibilityState extends UserStates {}

class GetUserInfoLoading extends UserStates {}

class GetUserInfoSuccess extends UserStates {}

class GetUserInfoFail extends UserStates  {
  final String? message;
  GetUserInfoFail(this.message);
}


class GetCurrentTripLoading extends UserStates{}

class GetCurrentTripSuccess extends UserStates{}

class GetCurrentTripFail extends UserStates {
  final String? message;

  GetCurrentTripFail(this.message);
}


class GetAssignedTripsLoading extends UserStates{}

class GetAssignedTripsSuccess extends UserStates{}

class GetAssignedTripsFail extends UserStates {
  final String? message;

  GetAssignedTripsFail(this.message);
}


class LoginUserLoading extends UserStates{}

class LoginUserSuccess extends UserStates{}

class LoginUserFail extends UserStates {
  final String? message;

  LoginUserFail(this.message);
}