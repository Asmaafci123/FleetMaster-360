import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fms/core/error/exceptions.dart';

import '../../../../data/data_sources/sqlite.dart';
import '../../../../data/models/risk_model/risk_model.dart';
import '../repository/trip_repo.dart';
part 'risk_event.dart';
part 'risk_state.dart';

class RiskBloc extends Bloc<RiskEvent, RiskState> {
  RiskBloc() : super(RiskInitial()) {
    on<RunRiskEvent>(_onRunRiskEvent);
    on<DoneRiskEvent>(_onDoneRiskEvent);
    on<RunRepeatRiskEvent>(_onRunRepeatRiskEvent);
    on<DoneRepeatRiskEvent>(_onDoneRepeatRiskEvent);
  }

  void _onRunRiskEvent(RunRiskEvent event, Emitter<RiskState> emit) async {
    // ToDo Update Done Colunm In DB
    await DBHelper.updateWhere(
        done: 1,
        distance: event.risk.distance ?? 0,
        riskId: event.risk.risk_ID ?? 0);
    emit(RunRiskState(risk: event.risk));
  }

  void _onDoneRiskEvent(DoneRiskEvent event, Emitter<RiskState> emit) async {
    try {
      TripRepositoryImplementation repo = TripRepositoryImplementation();
      final res = await repo.doneHazarData(event.risk);
      final isConverted = res.data?.data["isConverted"] ?? false;
      emit(DoneRiskState(isConverted: isConverted));
    } on RefreshTokenExpiredException catch (e) {
      emit(DoneRiskFailState(message: e.message));
    }
  }

  void _onRunRepeatRiskEvent(
      RunRepeatRiskEvent event, Emitter<RiskState> emit) async {
    emit(RunRepeatRiskState(risk: event.risk));
  }

  void _onDoneRepeatRiskEvent(
      DoneRepeatRiskEvent event, Emitter<RiskState> emit) async {
    emit(DoneRepeatRiskState());
  }
}
