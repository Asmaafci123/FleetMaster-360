abstract class Take5States {}

class InitialTake5State extends Take5States{}

class AddSiteRiskLoading extends Take5States{}

class AddSiteRiskSuccess extends Take5States{}

class AddSiteRiskFail extends Take5States{
  final String? message;

  AddSiteRiskFail(this.message);
}

class RemoveSiteRiskLoading extends Take5States{}

class RemoveSiteRiskSuccess extends Take5States{}

class RemoveSiteRiskFail extends Take5States{
  final String? message;

  RemoveSiteRiskFail(this.message);
}


class ChangeSiteRiskTypeLoading extends Take5States{}

class ChangeSiteRiskTypeSuccess extends Take5States{}

class ChangeSiteRiskTypeFail extends Take5States{
  final String? message;

  ChangeSiteRiskTypeFail(this.message);
}
