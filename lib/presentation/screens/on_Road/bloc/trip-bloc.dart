// import 'dart:convert';
//
// import 'package:fms/presentation/screens/on_Road/bloc/trip-events.dart';
// import 'package:fms/presentation/screens/on_Road/bloc/trip-state.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// import '../error_handler.dart';
// import '../models/trips_model.dart';
// import '../models/user_model.dart';
// import '../repository/trip_repo.dart';
// import '../sqlite.dart';
//
// class TripBloc extends Bloc<BaseTripEvent, BaseTripState> {
//   TripBloc() : super(BaseTripState()) {}
//   TripsModel? newData;
//   UserModel? userData;
//   bool? showInfo;
//
//   @override
//   Stream<BaseTripState> mapEventToState(BaseTripEvent event) async* {
//     TripRepositoryImplementation repo = new TripRepositoryImplementation();
//     Position position = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high);
//     final driverDataDB = await DBHelper.getData('driver_data');
//     if (driverDataDB.isNotEmpty)
//       userData = UserModel.fromJson(driverDataDB.first);
//
//     if (event is GetTripEvent) {
// //      yield TripLoadingState();
//       var dataDB = await DBHelper.getData('cemex_risk');
//       newData = TripsModel.fromJson({"data": dataDB});
//
//       yield TripSuccessState(trips: newData!);
//     } else if (event is AddHazarEvent) {
//       //AddHazarEvent
//       yield TripLoadingState();
//       final res = await repo.addHazarData(position);
//       if (res.hasErrorOnly) {
//         final error = ErrorHelper().getErrorMessage(res.error!);
//         yield TripFailedState(error);
//       } else {
//         yield AddRiskSaveState();
//       }
//     } else if (event is DoneHazarEvent) {
//       //DoneHazarEvent
//       showInfo = false;
//       yield TripLoadingState();
//       final res = await repo.doneHazarData(event.risk);
//       // ToDo Update Done Colunm In DB
//       await DBHelper.updateWhere(
//           done: 1, distance: event.risk.distance, riskId: int.parse(event.risk.riskId));
//       yield TripDoneState();
//     } else if (event is RemoveHazarEvent) {
//       //RemoveHazarEvent
//       yield TripLoadingState();
//       final res = await repo.removeHazarData(event.risk);
//       // ToDo Check IF Should Remove IT From DB
//       await DBHelper.deleteRisk('cemex_risk',int.parse( event.risk.riskId));
//       if (res.hasErrorOnly) {
//         // final CustomError error = res.error ;
//         final error = ErrorHelper().getErrorMessage(res.error!);
//         yield TripFailedState(error);
//       } else {
//         yield RemoveRiskSaveState();
//       }
//     } else if (event is CompleteTripEvent) {
//       yield TripLoadingState();
//       // Position currentLocation = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
//       final res = await repo.completeShipment(position, userData);
//       if (res.hasErrorOnly) {
//         // final CustomError error = res.error ;
//         final error = ErrorHelper().getErrorMessage(res.error!);
//         yield TripFailedState(error);
//       } else {
//         yield TripCompletedState(userData: userData!);
//       }
//     } else if (event is GetJobSiteRisksEvent) {
//       final res = await repo.getJobSiteRisks(position, userData);
//       if (res.hasErrorOnly) {
//         // final CustomError error = res.error ;
//         final error = ErrorHelper().getErrorMessage(res.error!);
//         yield TripFailedState(error);
//       } else {
//         yield GetJobSiteRisksSuccessState(jobSiteList: res.data);
//       }
//     } else if (event is StartTripEvent) {
//       yield TripLoadingState();
//       await DBHelper.deleteAll('cemex_risk');
//       await DBHelper.deleteAll('trip_risk');
//       await DBHelper.update('driver_data', null, 'shipmentId');
//       yield TripStartState();
//     } else if (event is SupportMobileEvent) {
//       yield TripLoadingState();
//       final res = await repo.mobileSupport();
//       final driverDataDB = await DBHelper.getData('driver_data');
//       if (driverDataDB.isNotEmpty)
//         userData = UserModel.fromJson(driverDataDB.first);
//       yield GetSupportNumberSuccessState(supportNumber: userData?.supportNo??"");
//     } else if (event is ShowRiskInfoEvent) {
//       showInfo = true;
//       yield StartShowRiskInfoState(showInfo: true);
//     }
//   }
// }
import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/core/error/exceptions.dart';
import 'package:fms/presentation/screens/on_Road/bloc/trip-events.dart';
import 'package:fms/presentation/screens/on_Road/bloc/trip-state.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../data/data_sources/sqlite.dart';
import '../../../../data/models/user_data_model/user_data_model.dart';
import '../../../../core/error/error_handler.dart';
import '../../../../data/models/trips_model.dart';
import '../repository/trip_repo.dart';

class TripBloc extends Bloc<BaseTripEvent, BaseTripState> {
  TripBloc() : super(BaseTripState()) {
    on<GetTripEvent>(_onGetTripEvent);
    on<AddHazarEvent>(_onAddHazarEvent);
    on<DoneHazarEvent>(_onDoneHazarEvent);
    on<RemoveHazarEvent>(_onRemoveHazarEvent);
    on<CompleteTripEvent>(_onCompleteTripEvent);
    //on<GetJobSiteRisksEvent>(_onGetJobSiteRisksEvent);
    on<StartTripEvent>(_onStartTripEvent);
   // on<SupportMobileEvent>(_onSupportMobileEvent);
    on<ShowRiskInfoEvent>(_onShowRiskInfoEvent);
  }

  TripsModel? newData;
  UserDataModel? userData;
  bool? showInfo;

  void _onGetTripEvent(GetTripEvent event, Emitter<BaseTripState> emit) async {
    emit(TripLoadingState());
    var dataDB = await DBHelper.getData('cemex_risk');
    newData = TripsModel.fromJson({"data": dataDB});
    emit(TripSuccessState(trips: newData!));
  }

  void _onAddHazarEvent(AddHazarEvent event, Emitter<BaseTripState> emit) async {
    emit(TripLoadingState());
    TripRepositoryImplementation repo = TripRepositoryImplementation();

    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      final res = await repo.addHazarData(position);

      if (res.hasErrorOnly) {
        final error = ErrorHelper().getErrorMessage(res.error!);
        emit(TripFailedState(error));
      } else {
        final isConverted = res.data?.data["isConverted"] ?? false;
        emit(AddRiskSaveState(isConverted: isConverted));
      }
    } on RefreshTokenExpiredException catch (e) {
      emit(TripFailedState(e.message));
    } catch (e) {
      emit(TripFailedState(e.toString()));
    }
  }


  void _onDoneHazarEvent(DoneHazarEvent event, Emitter<BaseTripState> emit) async {
    emit(TripLoadingState());
    TripRepositoryImplementation repo = TripRepositoryImplementation();
    showInfo = false;
    try {
      final res = await repo.doneHazarData(event.risk);

      if (res.hasErrorOnly) {
        final error = ErrorHelper().getErrorMessage(res.error!);
        emit(TripFailedState(error));
      } else {
        await DBHelper.updateWhere(
          done: 1,
          distance: event.risk.distance!,
          riskId: event.risk.risk_ID!,
        );
        final isConverted = res.data?.data["isConverted"] ?? false;
        emit(TripDoneState(isConverted: isConverted));
      }
    } on RefreshTokenExpiredException catch (_) {
      // ✅ هنا اعملي redirect للّوج إن، أو emit state معيّن
      emit(TripFailedState(_.message));
      // أو ممكن: add(LogoutEvent());
    } catch (e) {
      emit(TripFailedState(AppStrings.sessionHasBeenExpired.tr()));
    }
  }

  void _onRemoveHazarEvent(RemoveHazarEvent event, Emitter<BaseTripState> emit) async {
    emit(TripLoadingState());
    TripRepositoryImplementation repo = TripRepositoryImplementation();

    try {
      final res = await repo.removeHazarData(event.risk);
      await DBHelper.deleteRisk('cemex_risk', event.risk.risk_ID!);

      if (res.hasErrorOnly) {
        final error = ErrorHelper().getErrorMessage(res.error!);
        emit(TripFailedState(error));
      } else {
        final isConverted = res.data?.data["isConverted"] ?? false;
        emit(RemoveRiskSaveState(isConverted: isConverted));
      }
    } on RefreshTokenExpiredException catch (e) {
      emit(TripFailedState(e.message));
    } catch (e) {
      emit(TripFailedState(e.toString()));
    }
  }


  void _onCompleteTripEvent(CompleteTripEvent event, Emitter<BaseTripState> emit) async {
    emit(TripLoadingState());
    TripRepositoryImplementation repo = TripRepositoryImplementation();
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    final res = await repo.completeShipment(position, userData);

    if (res.hasErrorOnly) {
      final error = ErrorHelper().getErrorMessage(res.error!);
      emit(TripFailedState(error));
    } else {
      emit(TripCompletedState(userData: userData!));
    }
  }

  // void _onGetJobSiteRisksEvent(GetJobSiteRisksEvent event, Emitter<BaseTripState> emit) async {
  //   TripRepositoryImplementation repo = TripRepositoryImplementation();
  //   Position position = await Geolocator.getCurrentPosition(
  //       desiredAccuracy: LocationAccuracy.high);
  //   final res = await repo.getJobSiteRisks(position, userData);
  //
  //   if (res.hasErrorOnly) {
  //     final error = ErrorHelper().getErrorMessage(res.error!);
  //     emit(TripFailedState(error));
  //   } else {
  //     emit(GetJobSiteRisksSuccessState(jobSiteList: res.data));
  //   }
  // }

  void _onStartTripEvent(StartTripEvent event, Emitter<BaseTripState> emit) async {
    emit(TripLoadingState());
    await DBHelper.deleteAll('cemex_risk');
    await DBHelper.deleteAll('trip_risk');
    await DBHelper.update('driver_data', null, 'shipmentId');
    emit(TripStartState());
  }

  // void _onSupportMobileEvent(SupportMobileEvent event, Emitter<BaseTripState> emit) async {
  //   emit(TripLoadingState());
  //   TripRepositoryImplementation repo = TripRepositoryImplementation();
  //   final res = await repo.mobileSupport();
  //   final driverDataDB = await DBHelper.getData('driver_data');
  //
  //   if (driverDataDB.isNotEmpty) {
  //     userData = UserDataModel.fromJson(driverDataDB.first);
  //   }
  //
  //   emit(GetSupportNumberSuccessState(supportNumber: userData?.supportNo ?? ""));
  // }

  void _onShowRiskInfoEvent(ShowRiskInfoEvent event, Emitter<BaseTripState> emit) {
    showInfo = true;
    emit(StartShowRiskInfoState(showInfo: true));
  }
}
