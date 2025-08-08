import 'package:fms/data/models/responses/send_take5_response/send_take5_response.dart';

import '../../data/models/responses/get_take5_response/get_take5_response.dart';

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

class  GetTake5DataSuccess extends Take5States{
  final  GetTake5ResponseModel? getTake5ResponseModel;
  GetTake5DataSuccess(this.getTake5ResponseModel);
}

class  GetTake5DataFail extends Take5States{
  final String? message;

  GetTake5DataFail(this.message);
}


class  ChangeAnswerSuccess extends Take5States{}


class SaveStep1StartTimeLoading extends Take5States{}

class SaveStep1StartTimeSuccess extends Take5States{}

class SaveStep1StartTimeFail extends Take5States{
  final String? message;

  SaveStep1StartTimeFail(this.message);
}

class SaveStep2StartTimeLoading extends Take5States{}

class SaveStep2StartTimeSuccess extends Take5States{}

class SaveStep2StartTimeFail extends Take5States{
  final String? message;

  SaveStep2StartTimeFail(this.message);
}



class SaveStep1FalseIdsLoading extends Take5States{}

class  SaveStep1FalseIdsSuccess extends Take5States{
  final String? screen;

  SaveStep1FalseIdsSuccess(this.screen);
}

class SaveStep1FalseIdsFail extends Take5States{
  final String? message;

  SaveStep1FalseIdsFail(this.message);
}



class SaveTake5OnSiteRisksLoading extends Take5States{}

class  SaveTake5OnSiteRisksSuccess extends Take5States{}

class SaveTake5OnSiteRisksFail extends Take5States{
  final String? message;

  SaveTake5OnSiteRisksFail(this.message);
}

class SaveTake5EndOperationLoading extends Take5States{}

class  SaveTake5EndOperationSuccess extends Take5States{}

class SaveTake5StartOperationLoading extends Take5States{}

class  SaveTake5StartOperationSuccess extends Take5States{}
class  ConfirmSaveTake5UnLoadingSuccess extends Take5States{}

class SaveTake5UnLoadingFail extends Take5States{
  final String? message;

  SaveTake5UnLoadingFail(this.message);
}


class SaveStep2FalseIdsLoading extends Take5States{}

class  SaveStep2FalseIdsSuccess extends Take5States{}

class SaveStep2FalseIdsFail extends Take5States{
  final String? message;

  SaveStep2FalseIdsFail(this.message);
}


class SendTake5DataLoading extends Take5States{}

class SendTake5DataSuccess extends Take5States{
  final int? stage;
  final String? screen;
  final SendTake5ResponseModel? sendTake5ResponseModel;
  SendTake5DataSuccess(this.sendTake5ResponseModel,this.stage,this.screen);
}

class SendTake5DataStage2Success extends Take5States{
  final SendTake5ResponseModel? sendTake5ResponseModel;
  SendTake5DataStage2Success(this.sendTake5ResponseModel);
}

class SendTake5DataFail extends Take5States{
  final String? message;

  SendTake5DataFail(this.message);
}

class UpdateTake5OperationTimeState extends Take5States{}
class StartTake5OperationSuccess extends Take5States{}
class OnAmountEnteredSuccess extends Take5States{}

class SaveSelectedLocationLoading extends Take5States{}

class SaveSelectedLocationSuccess extends  Take5States{}

class SaveSelectedLocationFail extends  Take5States{
  final String? message;

  SaveSelectedLocationFail(this.message);
}


class ChangeReturnQtyFlagSuccess extends  Take5States{}