part of 'risk_bloc.dart';

abstract class RiskEvent extends Equatable {
  const RiskEvent();
}
class RunRiskEvent extends RiskEvent{
  final RiskModel risk;
  RunRiskEvent({required this.risk});

  @override
  List<Object> get props => [risk];
}


class DoneRiskEvent extends RiskEvent{
  final RiskModel risk;
  DoneRiskEvent({required this.risk});

  @override
  List<Object> get props => [risk];
}

class RunRepeatRiskEvent extends RiskEvent{
  final RiskModel risk;
  RunRepeatRiskEvent({required this.risk});

  @override
  List<Object> get props => [risk];
}
class DoneRepeatRiskEvent extends RiskEvent{
  DoneRepeatRiskEvent();
  @override
  List<Object> get props => [];
}