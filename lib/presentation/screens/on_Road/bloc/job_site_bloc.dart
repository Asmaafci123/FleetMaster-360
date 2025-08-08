import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:meta/meta.dart';

import '../../../../data/data_sources/sqlite.dart';
import '../../../../data/models/job_site_model/job_site_model.dart';
import '../../../../data/models/user_data_model/user_data_model.dart';
import '../../../../core/error/error_handler.dart';
import '../../../../data/models/jobsite_list.dart';
import '../repository/trip_repo.dart';

part 'job_site_event.dart';
part 'job_site_state.dart';

class JobSiteBloc extends Bloc<JobSiteEvent, JobSiteState> {
  JobSiteBloc() : super(JobSiteInitial());
  UserDataModel? userData;

  // @override
  // Stream<JobSiteState> mapEventToState(
  //   JobSiteEvent event,
  // ) async* {
  //   TripRepositoryImplementation repo = new TripRepositoryImplementation();
  //   Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
  //   final driverDataDB =  await DBHelper.getData('driver_data');
  //   if(driverDataDB.isNotEmpty) userData=  UserDataModel.fromJson(driverDataDB.first);
  //   // TODO: implement mapEventToState
  //   if(event is ChangeJobSiteEvent) {
  //     yield LoadingJobSiteState();
  //     final res = await repo.getRisksByJobSite(position, userData,event.jobSite);
  //     if (res.hasErrorOnly) {
  //       final  error = ErrorHelper().getErrorMessage(res.error!) ;
  //       yield JobSiteFailedState(error);
  //     } else {
  //
  //       yield ChangeJobSiteState(jobSiteRiskList:  res.data );
  //     }
  //
  //   }
  //   if(event is ChangeJobSiteRiskEvent) {
  //     yield ChangeJobSiteRiskState(indexList: event.index);
  //   }
  //   }
}
