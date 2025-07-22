import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/logic/terms_and_conditions/terms_and_conditions_state.dart';

import '../../../data/repositories/app_rep.dart';

class TermsAndConditionsCubit extends Cubit<TermsAndConditionsStates> {
  static  TermsAndConditionsCubit get(context) => BlocProvider.of(context);
  final AppRepository appRepository;

  TermsAndConditionsCubit ({required this.appRepository}) : super( InitialAdminLoginState());



  bool agreeFlag=false;
  Future<void> getTermsAndConditions() async {
    emit(GetTermsAndConditionsLoading());
    final result = await appRepository.getTermsAndConditions(
        languageId: 2,
    token: AppConstants.accessToken); //delete spaces in password
    result.fold((failure) {
      emit(GetTermsAndConditionsFail(failure.message));
    }, (getTermsAndConditionsResponse) {
      AppConstants.termsAndConditions=getTermsAndConditionsResponse;
      emit(GetTermsAndConditionsSuccess());
    });
  }


  changeAgreeFlag(bool flag)
  {
    agreeFlag=flag;
    emit(ChangeAgreeFlagSuccessState());
  }


  void acceptTermsAndConditions(bool isAdmin) async {
    emit(AcceptTermsAndConditionsLoadingState());
    final result = await appRepository.acceptTermsAndConditions(
      userNumber:AppConstants.userNumber.toString(),
        token: AppConstants.accessToken,
        isAdmin: isAdmin,
        languageId: 2);
    result.fold((failure) {
      emit(AcceptTermsAndConditionsErrorState(failure.message));
    }, (acceptTermsAndConditionsResponse) {
      emit(AcceptTermsAndConditionsSuccessState());
    });
  }
}
