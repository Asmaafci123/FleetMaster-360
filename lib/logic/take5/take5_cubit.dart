import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/data/models/onsite_risk_model/onsite_risk_model.dart';
import 'package:fms/data/models/question_model/question_model.dart';
import 'package:fms/logic/take5/take5_state.dart';
import '../../core/constants/app_constants.dart';
import '../../data/repositories/app_rep.dart';

class Take5Cubit extends Cubit<Take5States> {
  static Take5Cubit get(context) => BlocProvider.of(context);
  final AppRepository appRepository;

  Take5Cubit({required this.appRepository}) : super(InitialTake5State());
  String? selectedCategory;
  OnSiteRiskModel? selectedRisk;
  List<OnSiteRiskModel> onsiteRisks=[];
  List<QuestionModel>step1=[];
  List<QuestionModel>step2=[];

  Future<void>getTake5Data()async
  {
    emit(GetTake5DataLoading());
    final result = await appRepository.getTake5Data(
        languageId: AppConstants.languageId ?? 2,
        userNumber: AppConstants.userNumber ?? 0,
        token: AppConstants.accessToken,
        tripId: AppConstants.currentSubTrip?.tripId??"",
        truckId: AppConstants.installedTruck?.truckId??"",
        tripLocationId: 1
    );
    result.fold((failure) {
      emit(GetTake5DataFail(failure.message));
    }, (getTake5DataResponse) {
      step1=getTake5DataResponse.data?.stepOne??[];
      step2=getTake5DataResponse.data?.stepTwo??[];
      onsiteRisks=getTake5DataResponse.data?.onSiteRisks??[];
      for(int i=0;i<onsiteRisks.length;i++)
      {
        onsiteRisksCategories.add(onsiteRisks[i].category);
      }

      emit(GetTake5DataSuccess());
    });
  }


  List<String>onsiteRisksCategories=[];
  List<String>waysToDealWithOnSiteRisk=[];
  List<OnSiteRiskModel> onSiteRisksBasedOnCategory=[];

  List<String> selectedSolutions = [];

  List<Map<String, dynamic>> selectedRisks = [];

  void addRisk() {
    if (selectedRisk != null && selectedSolutions.isNotEmpty) {
      selectedRisks.add({
        'risk': selectedRisk,
        'solutions': List<String>.from(selectedSolutions),
      });
      selectedRisk = null;
      selectedCategory=null;
      selectedSolutions.clear();
    }
    emit(AddSiteRiskSuccess());
  }

  void removeRisk(int index) {
    selectedRisks.removeAt(index);
    emit(RemoveSiteRiskSuccess());
  }




  void changeSelectedRiskCategory(String? value) {
    selectedCategory = value;
    selectedRisk = null;
    selectedSolutions.clear();
    onSiteRisksBasedOnCategory.clear();
    for(int i=0;i<onsiteRisks.length;i++)
      {
        if(onsiteRisks[i].category==value)
          {
            onSiteRisksBasedOnCategory.add(onsiteRisks[i]);
          }
      }
    emit(ChangeOnSiteRiskCategorySuccess());
  }

  void changeSelectedRisk(OnSiteRiskModel? value) {
    selectedRisk =value;
    selectedSolutions.clear();
    emit(ChangeOnSiteRiskSuccess());
  }

}
