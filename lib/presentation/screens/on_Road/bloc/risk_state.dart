part of 'risk_bloc.dart';

abstract class RiskState extends Equatable {
  const RiskState();
  @override
  List<Object> get props => [];
}

class RiskInitial extends RiskState {
  @override
  List<Object> get props => [];
}
class RiskLoadingState extends RiskState {
  @override
  List<Object> get props => [];
}

class RunRiskState extends RiskState {
  final RiskModel risk;
  RunRiskState({required this.risk});
  @override
  List<Object> get props => [risk];
}
class DoneRiskState extends RiskState {
  final bool? isConverted;
  const DoneRiskState({required this.isConverted});
  @override
  List<Object> get props => [];
}
class DoneRiskFailState extends RiskState {
  final String message;
  DoneRiskFailState({required this.message});

  @override
  List<Object> get props => [message];
}

class RiskFailedState extends RiskState {
  final dynamic error;
  RiskFailedState(this.error);
  @override
  // TODO: implement props
  List<Object> get props => [error];
}

class RunRepeatRiskState extends RiskState {
  final RiskModel risk;
  const RunRepeatRiskState({required this.risk});
  @override
  List<Object> get props => [risk];
}

class DoneRepeatRiskState extends RiskState {
  @override
  List<Object> get props => [];
}