import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/data/repositories/user_repo.dart';
import '../../data/services/device_info_service/device_info_service.dart';
import 'user_state.dart';

class UserCubit extends Cubit<UserStates> {
  static UserCubit get(context) => BlocProvider.of(context);
  final UserRepository userRepository;
  final DeviceInfoService deviceInfoService;
  UserCubit({required this.userRepository,required this.deviceInfoService}) : super(InitialAdminLoginState());

  TextEditingController serialNumberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool isTextVisible = false;

  void changeTextVisibility(bool value) {
    isTextVisible = value;
    emit(ChangePasswordVisibilityState());
  }

  String errorMessage = '';
  String? deviceId="";
  Future<void> loginUser(bool isAdmin) async {
    emit(LoginUserLoading());
    final info = await deviceInfoService.getDeviceInfo();
    StringBuffer deviceIdBuffer = StringBuffer();

    info.forEach((key, value) {
      deviceIdBuffer.writeln('$key: $value');
    });
     deviceId = deviceIdBuffer.toString();
    final result = await userRepository.loginUser(
        userNumber: int.parse(serialNumberController.text
            .split(" ")
            .join("")),
        isAdmin: isAdmin,//delete spaces in serial number
        password: passwordController.text.split(" ").join(""),
        deviceId:deviceId,
        languageId: AppConstants.languageId??2); //delete spaces in password
    result.fold((failure) {
      errorMessage = failure.message;
      emit(LoginUserFail(failure.message));
    }, (adminResponse) {
      AppConstants.termsAndConditionsAccept=adminResponse.data.termsAndConditionsAccept;
      AppConstants.userNumber=adminResponse.data.userNumber;
      AppConstants.deviceId=info['deviceId'];
      emit(LoginUserSuccess());
    });
  }



  Future<void> getUserInfo() async {
    emit(GetUserInfoLoading());
    final result = await userRepository.getUserInfo(
        userNumber:AppConstants.userNumber??0, //delete spaces in serial number
        languageId:AppConstants.languageId??2); //delete spaces in password
    result.fold((failure) {
      errorMessage = failure.message;
      emit(GetUserInfoFail(failure.message));
    }, (getUserInfoResponse) {
      AppConstants.userModel=getUserInfoResponse.data;
      print('userModel : ${AppConstants.userModel}');
      emit(GetUserInfoSuccess());
    });
  }


  Future<void> getAssignedTrips() async {
    emit(GetAssignedTripsLoading());
    final result = await userRepository.getAssignedTrips(
        driverNumber: int.parse(serialNumberController.text.split(" ").join("")));//delete spaces in password
    result.fold((failure) {
      errorMessage = failure.message;
      emit(GetAssignedTripsFail(failure.message));
    },(getAssignedTripsResponse){
      //  AppConstants.user = userResponse.data.userAPIModel;
     // AppConstants.userModel=getAssignedTripsResponse.data.
      emit(GetAssignedTripsSuccess());
    });
  }

  Future<void> getCurrentTrip() async {
    emit(GetCurrentTripLoading());
    final result = await userRepository.getCurrentTrip(
        driverNumber: int.parse(serialNumberController.text.split(" ").join("")));
    result.fold((failure) {
      errorMessage = failure.message;
      emit(GetCurrentTripFail(failure.message));
    },(userResponse){
      //  AppConstants.user = userResponse.data.userAPIModel;
      emit(GetCurrentTripSuccess());
    });
  }

}
