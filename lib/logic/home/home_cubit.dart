import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/app_constants.dart';
import '../../data/repositories/app_rep.dart';
import 'home_states.dart';

class HomeCubit extends Cubit<HomeStates> {
  static HomeCubit get(context) => BlocProvider.of(context);
  final AppRepository appRepository;

  HomeCubit({required this.appRepository}) : super(InitialHomeState());

  Future<void> getTrips() async {
    emit(GetTripsLoading());
    final result = await  appRepository.getTrips(
        driverNumber: AppConstants.userNumber.toString() ,
        truckId:  AppConstants.installedTruck?.truckNumber.toString()??"",
        languageId: AppConstants.languageId??2);
    result.fold((failure) {
      emit(GetTripsFail(failure.message));
    }, (getTripsResponse) {

      emit(GetTripsSuccess());
    });
  }

}