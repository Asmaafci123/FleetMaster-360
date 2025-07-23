

import '../../../../../core/error/base_error.dart';
import '../../../../../data/models/user_data_model/user_data_model.dart';

class BaseSplashState {}

class SplashSuccessState extends BaseSplashState {
  final bool goToHomePage;
  final bool goToLoginPage;
  final bool goToMobilePage;
  final bool goToSafetDestinationsPage;
  final bool isConverted;
  UserDataModel? userData;

  SplashSuccessState({
    this.goToLoginPage = false,
    required this.goToSafetDestinationsPage,
    this.goToHomePage = false,
    this.goToMobilePage = false,
    this.userData,
    required this.isConverted});
}

class SplashLoadingState extends BaseSplashState {}

class SplashInitLoading extends BaseSplashState {}

class SplashFailedState extends BaseSplashState {
  final String? message;
  SplashFailedState(this.message);
}

