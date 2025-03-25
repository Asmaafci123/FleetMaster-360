abstract class AdminStates {}

class InitialAdminLoginState extends AdminStates {}

class ChangePasswordVisibilityState extends AdminStates {}


class LoginAdminLoading extends AdminStates {}

class LoginAdminSuccess extends AdminStates {}

class LoginAdminFail extends AdminStates  {
  final String? message;
  LoginAdminFail(this.message);
}
