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


class ChangeOnSiteRiskCategoryLoading extends Take5States{}

class ChangeOnSiteRiskCategorySuccess extends Take5States{}

class ChangeOnSiteRiskCategoryFail extends Take5States{
  final String? message;

  ChangeOnSiteRiskCategoryFail(this.message);
}


class ChangeOnSiteRiskLoading extends Take5States{}

class ChangeOnSiteRiskSuccess extends Take5States{}

class ChangeOnSiteRiskFail extends Take5States{
  final String? message;

  ChangeOnSiteRiskFail(this.message);
}


class GetTake5DataLoading extends Take5States{}

class  GetTake5DataSuccess extends Take5States{}

class  GetTake5DataFail extends Take5States{
  final String? message;

  GetTake5DataFail(this.message);
}
