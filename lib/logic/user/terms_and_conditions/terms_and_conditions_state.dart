abstract class TermsAndConditionsStates {}

class InitialAdminLoginState extends TermsAndConditionsStates{}

class GetTermsAndConditionsLoading extends TermsAndConditionsStates{}

class GetTermsAndConditionsSuccess extends TermsAndConditionsStates {}

class GetTermsAndConditionsFail extends TermsAndConditionsStates  {
  final String? message;
  GetTermsAndConditionsFail(this.message);
}

class ChangeAgreeFlagSuccessState extends TermsAndConditionsStates{}