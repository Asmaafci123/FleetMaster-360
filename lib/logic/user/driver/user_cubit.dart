import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/data/repositories/user_repo.dart';
import 'user_state.dart';


class UserCubit extends Cubit<UserStates> {
  static UserCubit get(context) => BlocProvider.of(context);
  final UserRepository userRepository;

  UserCubit({required this.userRepository}) : super(InitialLoginState());

  TextEditingController serialNumberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool isTextVisible = false;

// hide or visible password text
  void changeTextVisibility(bool value) {
    isTextVisible = value;
    emit(ChangePasswordVisibilityState());
  }
  String errorMessage = '';

  Future<void> loginUser() async {
    emit(LoginUserLoading());
    final result = await userRepository.loginUser(
        driverNumber: int.parse(serialNumberController.text.split(" ").join("")),//delete spaces in serial number
        password: passwordController.text.split(" ").join(""));//delete spaces in password
    result.fold((failure) {
      errorMessage = failure.message;
      emit(LoginUserFail(failure.message));
    },(userResponse){
    //  AppConstants.user = userResponse.data.userAPIModel;
      emit(LoginUserSuccess());
    });
  }


  Future<void> getAssignedTrips() async {
    emit(GetAssignedTripsLoading());
    final result = await userRepository.getAssignedTrips(
        driverNumber: int.parse(serialNumberController.text.split(" ").join("")));//delete spaces in password
    result.fold((failure) {
      errorMessage = failure.message;
      emit(GetAssignedTripsFail(failure.message));
    },(userResponse){
      //  AppConstants.user = userResponse.data.userAPIModel;
      emit(GetAssignedTripsSuccess());
    });
  }

  Future<void> getCurrentTrip() async {
    emit(GetCurrentTripLoading());
    final result = await userRepository.getCurrentTrip(
        driverNumber: int.parse(serialNumberController.text.split(" ").join("")));//delete spaces in password
    result.fold((failure) {
      errorMessage = failure.message;
      emit(GetCurrentTripFail(failure.message));
    },(userResponse){
      //  AppConstants.user = userResponse.data.userAPIModel;
      emit(GetCurrentTripSuccess());
    });
  }
}