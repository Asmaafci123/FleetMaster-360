abstract class TermsAndConditionsStates {}

class InitialAdminLoginState extends TermsAndConditionsStates{}

class GetTermsAndConditionsLoading extends TermsAndConditionsStates{}

class GetTermsAndConditionsSuccess extends TermsAndConditionsStates {}

class GetTermsAndConditionsFail extends TermsAndConditionsStates  {
  final String? message;
  GetTermsAndConditionsFail(this.message);
}

class ChangeAgreeFlagSuccessState extends TermsAndConditionsStates{}


class AcceptTermsAndConditionsLoadingState extends TermsAndConditionsStates{}

class AcceptTermsAndConditionsSuccessState extends TermsAndConditionsStates{}

class AcceptTermsAndConditionsErrorState extends TermsAndConditionsStates {
  final String? message;
  AcceptTermsAndConditionsErrorState(this.message);
}
