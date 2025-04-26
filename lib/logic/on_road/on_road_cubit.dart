import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/data/models/stop_option_model/stop_option_model.dart';
import '../../data/models/risk_model/risk_model.dart';
import '../../data/repositories/app_rep.dart';
import 'on_road_state.dart';

class OnRoadCubit extends Cubit<OnRoadStates> {
  static OnRoadCubit get(context) => BlocProvider.of(context);
  final AppRepository appRepository;

  OnRoadCubit({required this.appRepository}) : super(InitialOnRoadState());
  TextEditingController serialNumberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  List<RiskModel> allRisks = [
   // RiskModel(riskId: "1", riskDescriptionEnglish: "Risk 1", riskDescriptionArabic: "خطر 1", lat:"27.201684003440754" , long: "31.010839850388884", done:0),
  //  RiskModel(riskId: "2", riskDescriptionEnglish: "Risk 2", riskDescriptionArabic: "خطر 2", lat:"27.168067200933788" , long: " 31.17792170235203", done:0),
 //   RiskModel(riskId: "3", riskDescriptionEnglish: "Risk 3", riskDescriptionArabic: "خطر 3", lat:"27.188691641920922" , long: "31.1015127276236", done:0),
  ];


  Future<void> getAllRisks() async {
    emit(GetAllRisksSuccess());
    // emit(GetAllRisksLoading());
    // final result = await appRepository.getAllRisks();//delete spaces in password
    // result.fold((failure) {
    //   emit(GetAllRisksFail(failure.message));
    // },(allRisksResponse){
    //   allRisks=allRisksResponse.data;
    //   emit(GetAllRisksSuccess());
    // });
  }


  int selectedIndex = 2;


  void changeSelectedIndex(int index)
  {
    selectedIndex=index;
    emit( ChangeSelectedIndexSuccess());
  }

  List<Map<String, dynamic>> stopOptions = [
    {
      "id": "ban",
      "label": "موقع محظور",
      "icon": Icons.block,
      "color": Colors.red
    },
    {
      "id": "morning",
      "label": "تعتيق صباحي",
      "icon": Icons.wb_sunny,
      "color": Colors.yellow
    },
    {
      "id": "break",
      "label": "استراحة",
      "icon": Icons.free_breakfast,
      "color": Colors.brown
    },
  ];

  List<StopOptionModel>stopOptionsDynamic=[];
  Future<void>getStopOptions()async
  {
    emit(GetStopOptionsLoading());
    final result = await appRepository.getStopOptions(languageId: AppConstants.languageId??2);//delete spaces in password
    result.fold((failure) {
      emit(GetStopOptionsFail(failure.message));
    },(getStopOptions){
      stopOptionsDynamic=getStopOptions.data??[];
      emit(GetStopOptionsSuccess());
    });
  }

  StopOptionModel? selectedStopOption;
  Timer? _timer;
  Duration elapsedTime = Duration.zero;

  void changeSelectedStopOption(StopOptionModel option)
  {
    _timer?.cancel();
    elapsedTime = Duration.zero;
    selectedStopOption=option;
    emit(ChangeSelectedStopOptionSuccess());
  }

  void startStopTimer()
  {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      elapsedTime += Duration(seconds: 1);
    });
    emit(UpdateStopTimerSuccess());
  }
  void stopTimer() {
    _timer?.cancel();
    elapsedTime = Duration.zero;
    selectedStopOption=null;
    emit(StopTimerSuccess());
  }


  List<String> breakdownReasons = [
    "إطار مثقوب",
    "مشكلة في المحرك",
    "نفاد الوقود",
    "عطل كهربائي",
    "مشاكل في المكابح",
    "أخرى"
  ];

  List<String> breakdownSolutions = [
    "استبدال الإطار",
    "إصلاح المحرك",
    "التزود بالوقود",
    "إعادة تشغيل البطارية",
    "طلب المساعدة",
  ];

  String selectedReason = "";
  String selectedSolution = "";

  DateTime? startTime;
  DateTime? endTime;
  String breakdownDuration = "00:00:00";
  Timer? timer;

  void setBreakdownReason(String reason) {
    selectedReason = reason;
    emit(OnRoadBreakdownReasonUpdated());
  }

  void setBreakdownSolution(String solution) {
    selectedSolution = solution;
    emit(OnRoadBreakdownSolutionUpdated());
  }


  TextEditingController maintenanceNoteController=TextEditingController();

  void startBreakdown() {
    startTime = DateTime.now();
    endTime = null;
    _startTimer();
    emit(OnRoadBreakdownStarted());
  }

  void endBreakdown() {
    if (startTime != null) {
      endTime = DateTime.now();
      _calculateDuration();
      _stopTimer();
      emit(OnRoadBreakdownEnded());
    }
  }

  void _startTimer() {
    _stopTimer();
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      _calculateDuration();
      emit(OnRoadBreakdownTimerUpdated());
    });
  }

  void _stopTimer() {
    timer?.cancel();
  }

  void _calculateDuration() {
    if (startTime != null) {
      final duration = DateTime.now().difference(startTime!);
      breakdownDuration =
      "${duration.inHours.toString().padLeft(2, '0')}:${(duration.inMinutes % 60).toString().padLeft(2, '0')}:${(duration.inSeconds % 60).toString().padLeft(2, '0')}";
      emit(OnRoadBreakdownDurationUpdated());
    }
  }
}