import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/data/repositories/user_repo.dart';
import 'admin_state.dart';

class AdminCubit extends Cubit<AdminStates> {
  static AdminCubit get(context) => BlocProvider.of(context);
  final UserRepository userRepository;

  AdminCubit({required this.userRepository}) : super(InitialAdminLoginState());

  TextEditingController serialNumberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool isTextVisible = false;

  void changeTextVisibility(bool value) {
    isTextVisible = value;
    emit(ChangePasswordVisibilityState());
  }

  String errorMessage = '';

  Future<void> loginAdmin() async {
    emit(LoginAdminLoading());
    final result = await userRepository.loginAdmin(
        adminNumber: int.parse(serialNumberController.text
            .split(" ")
            .join("")), //delete spaces in serial number
        password: passwordController.text.split(" ").join(""),
        languageId: 1); //delete spaces in password
    result.fold((failure) {
      errorMessage = failure.message;
      emit(LoginAdminFail(failure.message));
    }, (adminResponse) {
      //  AppConstants.user = userResponse.data.userAPIModel;
      AppConstants.termsAndConditionsAccept=adminResponse.data.termsAndConditionsAccept;
      AppConstants.adminNumber=adminResponse.data.userNumber;
      emit(LoginAdminSuccess());
    });
  }
}
