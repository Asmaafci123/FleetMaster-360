import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/data/repositories/app_rep.dart';
import 'confirm_convert_trip_states.dart';

class ConfirmConvertTripCubit extends Cubit<ConfirmConvertTripStates> {
  static ConfirmConvertTripCubit get(context) => BlocProvider.of(context);
  final AppRepository appRepository;

  ConfirmConvertTripCubit({required this.appRepository}) : super(InitialConfirmConvertTripState());

  Future<void> confirmConvertTrip()async
  {
    emit(ConfirmConvertTripLoading());
    final result = await appRepository.confirmConvertTrip(
        userNumber: AppConstants.userNumber??0,
        truckId: AppConstants.installedTruck?.truckId.toString() ?? "",
        tripId: AppConstants.currentSubTrip?.tripId.toString()??"",
        languageId: AppConstants.languageId ?? 2,
        token: AppConstants.accessToken);
    result.fold((failure) {
      emit(ConfirmConvertTripFail(failure.message));
    }, (confirmConvertTripResponse) {
      emit(ConfirmConvertTripSuccess());
    });
  }
}