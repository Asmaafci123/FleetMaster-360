import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/core/error/exceptions.dart';
import 'package:fms/presentation/screens/splsh/presentation/bloc/splash-event.dart';
import 'package:fms/presentation/screens/splsh/presentation/bloc/splash-state.dart';

import '../../../../../data/models/user_data_model/user_data_model.dart';
import '../repositories/splsh-repositories-implementation.dart';

class SplashBloc extends Bloc<BaseSplashEvent, BaseSplashState> {
  SplashBloc(super.initialState) {
    on<GetSplashEvent>(_onGetSplashEvent);
  }

  void _onGetSplashEvent(
      GetSplashEvent event, Emitter<BaseSplashState> emit) async {
    emit(SplashLoadingState());
    SplashRepositoryImplementation res = SplashRepositoryImplementation();
    // TODO: implement mapEventToState
//    final dataDB =  await DBHelper.getData('cemex_risk');
    // final driverDataDB = await DBHelper.getData('driver_data');
    UserDataModel? userData;
//    print(driverDataDB);
//     if (driverDataDB.isNotEmpty) {
//       userData = UserModel.fromJson(driverDataDB.first);
//     }
    userData = UserDataModel(
        mobile: "724823345",
        shipmentId: "1",
        country: "Egypt",
        supportNo: "1343",
        company: "Cement",
        destination: "");
    try {
      emit(SplashLoadingState());
      if (userData.mobile.isNotEmpty) {
        //if (userData.company == "Cement")
        //   {
        //     yield SplashSuccessState(goToLoginPage: false,goToSafetDestinationsPage: true, goToHomePage: false, goToMobilePage: false, userData: userData);
        //   }
        // else
        //   {
        //     res.allRisk();
        //     yield SplashSuccessState(goToLoginPage: false, goToSafetDestinationsPage: false,goToHomePage: true, goToMobilePage: false, userData: userData);
        //   }
        // {
        final result = await res.allRisk();
        emit(SplashSuccessState(
            goToLoginPage: false,
            goToSafetDestinationsPage: false,
            isConverted: result.data?.data["isConverted"],
            goToHomePage: true,
            goToMobilePage: false,
            userData: userData));
        // }
      } else {
        emit(SplashSuccessState(
            goToLoginPage: false,
            isConverted: false,
            goToSafetDestinationsPage: false,
            goToHomePage: false,
            goToMobilePage: true));
      }
    }  on RefreshTokenExpiredException catch (e) {
      emit(SplashFailedState(e.message));
    } catch (e, s) {
      print("+++++++++++++++++++++++++!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
      print("e $e");
      print("s $s");
      print("+++++++++++++++++++++++++!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
    }
  }
}
