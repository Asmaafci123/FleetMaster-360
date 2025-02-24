

import '../../../../data/models/risk_model/risk_model.dart';

class BaseTripEvent{}

class GetTripEvent extends BaseTripEvent{}

class AddHazarEvent extends BaseTripEvent{}

class DoneHazarEvent extends BaseTripEvent{
  final RiskModel risk;
  DoneHazarEvent({required this.risk});
}

class RemoveHazarEvent extends BaseTripEvent{
  final RiskModel risk;
  RemoveHazarEvent({required this.risk});
}

class CompleteTripEvent extends BaseTripEvent{
}

class StartTripEvent extends BaseTripEvent{}

class SupportMobileEvent extends BaseTripEvent{}

class ShowRiskInfoEvent extends BaseTripEvent{}

class GetJobSiteRisksEvent extends BaseTripEvent{
}