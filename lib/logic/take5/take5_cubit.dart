import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/logic/take5/take5_state.dart';
import '../../data/repositories/app_rep.dart';

class Take5Cubit extends Cubit<Take5States> {
  static Take5Cubit get(context) => BlocProvider.of(context);
  final AppRepository appRepository;

  Take5Cubit({required this.appRepository}) : super(InitialTake5State());
  String? selectedType;
  String? selectedRisk;

  Map<String, List<String>> riskCategories = {
    'صحي': ['رفع الأحمال', 'التعرض للمواد الكيميائية'],
    'ميكانيكي': ['عطل الآلة', 'سطح زلق'],
    'بيئي': ['حرارة شديدة', 'أمطار غزيرة'],
  };

  Map<String, List<String>> riskSolutions = {
    'رفع الأحمال': ['ارتداء معدات السلامة', 'تجنب التحميل الزائد'],
    'التعرض للمواد الكيميائية': [
      'استخدام القفازات',
      'العمل في منطقة جيدة التهوية'
    ],
    'عطل الآلة': ['الصيانة الدورية', 'تدريب على الإيقاف الطارئ'],
    'سطح زلق': ['استخدام الحصائر المضادة للانزلاق', 'ارتداء أحذية مناسبة'],
    'حرارة شديدة': ['البقاء مرطبًا', 'ارتداء ملابس مقاومة للحرارة'],
    'أمطار غزيرة': ['استخدام ملابس مضادة للماء', 'القيادة بحذر'],
  };

  List<String> selectedSolutions = [];

  List<Map<String, dynamic>> selectedRisks = [];

  void addRisk() {
    if (selectedRisk != null && selectedSolutions.isNotEmpty) {
      selectedRisks.add({
        'risk': selectedRisk,
        'solutions': List<String>.from(selectedSolutions),
      });
      selectedRisk = null;
      selectedType=null;
      selectedSolutions.clear();
    }
    emit(AddSiteRiskSuccess());
  }

  void removeRisk(int index) {
    selectedRisks.removeAt(index);
    emit(RemoveSiteRiskSuccess());
  }


  void changeRiskType(String? value) {
    selectedType = value;
    selectedRisk = null;
     selectedSolutions.clear();
    emit(ChangeSiteRiskTypeSuccess());
  }
}
