import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/logic/user/terms_and_conditions/terms_and_conditions_state.dart';

import '../../../data/repositories/app_rep.dart';

class TermsAndConditionsCubit extends Cubit<TermsAndConditionsStates> {
  static  TermsAndConditionsCubit get(context) => BlocProvider.of(context);
  final AppRepository appRepository;

  TermsAndConditionsCubit ({required this.appRepository}) : super( InitialAdminLoginState());


  String? termsAndConditionsText;
  bool agreeFlag=false;
  Future<void> getTermsAndConditions() async {
    emit(GetTermsAndConditionsLoading());
    final result = await appRepository.getTermsAndConditions(

        languageId: 1); //delete spaces in password
    result.fold((failure) {
      emit(GetTermsAndConditionsFail(failure.message));
    }, (getTermsAndConditionsResponse) {
      termsAndConditionsText=getTermsAndConditionsResponse;
      emit(GetTermsAndConditionsSuccess());
    });
  }


  changeAgreeFlag(bool flag)
  {
    agreeFlag=flag;
    emit(ChangeAgreeFlagSuccessState());
  }

}
