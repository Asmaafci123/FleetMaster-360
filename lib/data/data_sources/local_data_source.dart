

import 'package:fms/data/models/risk_model/risk_model.dart';
import 'package:fms/data/models/stop_model/stop_model.dart';

import '../../core/constants/keys.dart';
import 'boxs.dart';

abstract class LocalDataSource {
  // responses
  // Future<void> cacheUser(User user);
  // User? getCachedUser();
  // void clearCachedUser();

  // Future<void> cacheTrip(Trip trip);
  // Trip? getCachedTrip();
  //
  Future<void> cacheStopStartTime(StopModel stopModel);
  StopModel?  getStopStartTime();

  // Future<void> cacheDrivers(List<Driver> drivers);
  // List<Driver>? getCachedDrivers();
  // Future<void> cacheTake5Together(List<Take5TogetherModel> notes);
  // List<Take5TogetherModel>? getCachedTake5Together();
  //
  // String cacheAllTripStepsModel(AllTripStepsModel allTripStepsModel);
  // AllTripStepsModel? getCachedAllTripStepsModel();
   void clearCollection();
  //
  // Future<void> cacheStartShowViolationsDateTime(DateTime? date);
  // Future<void> cacheStartPreCheckDateTime(DateTime? date);
  // DateTime? getCachedStartShowViolationsDateTime();
  // DateTime? getCachedStartPreCheckDateTime();
  //
  // Future<void> cacheStartStepOneDateTime(DateTime? date);
  // DateTime? getCachedStartStepOneDateTime();
  //
  // Future<void> cacheStartStepTwoDateTime(DateTime? date);
  // DateTime? getCachedStartStepTwoDateTime();

  Future<void> cacheAllRisks(List<RiskModel> allRisks);
  List<RiskModel>? getCachedAllRisks();
}

class LocalDataSourceImpl implements LocalDataSource {
  //final LocalStorageService localStorageService;
  //LocalDataSourceImpl({required this.localStorageService});
  // @override
  // Future<void> cacheUser(User user) async {
  //   final box = Boxes.getUser();
  //   box.put(userKey, user);
  //   // box.add(user);
  //   // print(box.getAt(0));
  //   //print('***');
  // }
  //
  // @override
  // User? getCachedUser() {
  //   final box = Boxes.getUser();
  //   print(box.get(userKey));
  //   return box.get(userKey);
  // }


  // @override
  // void clearCachedUser(){
  //   final box = Boxes.getUser();
  //   final box1 = Boxes.getStartPreCheckDate();
  //   final box2 = Boxes.getStartStepOneDate();
  //   box.clear();
  //   box1.clear();
  //   box2.clear();
  // }
  //
  // @override
  // Future<void> cacheTakeFiveSurvey(TakeFiveSurvey takeFiveSurvey) async {
  //   final box = Boxes.getTakeFiveBox();
  //   box.put(takeFiveSurveyKey, takeFiveSurvey.toJson());
  //   print(TakeFiveSurvey.fromJson(box.get(takeFiveSurveyKey)));
  // }

  @override
  Future<void>cacheStopStartTime(StopModel stopModel) async {
    final box = Boxes.getStopModel();
    await box.put(stopModelKey, stopModel);
    // final cachedModel = box.get(stopModelKey);
    // print(cachedModel);
  }

  @override
  StopModel? getStopStartTime() {
    final box = Boxes.getStopModel();
    return box.get(stopModelKey);
  }

  // @override
  // TakeFiveSurvey? getCachedTakeFiveSurvey() {
  //   final box = Boxes.getTakeFiveBox();
  //   if (box.get(takeFiveSurveyKey) == null) {
  //     return null;
  //   } else {
  //     Map<String, dynamic> json =
  //     Map<String, dynamic>.from(box.get(takeFiveSurveyKey));
  //     return TakeFiveSurvey.fromJson(json);
  //   }
  // }

  @override
  Future<void> cacheAllRisks(List<RiskModel>allRisks ) async {
    final box = Boxes.getAllRisks();
    List<Map<String,dynamic>>mappedAllRisks=[];
    // for(var risk in allRisks)
    // {
    //   mappedAllRisks.add(risk.toJson());
    // }
    box.put(allRisksKey,allRisks);
    print(mappedAllRisks);
  }

  @override
  List<RiskModel>? getCachedAllRisks() {
    final box = Boxes.getAllRisks();
    if (box.get(allRisksKey) == null) {
      return null;
    } else {
      List<RiskModel>?drivers=[];
      drivers=box.get(allRisksKey);
      return drivers;
    }
  }
  // @override
  // Future<void> cacheTake5Together(List<Take5TogetherModel> notes)async
  // {
  //   final box = Boxes.getTakeFiveBox();
  //   List<Map<String,dynamic>>mappedNotes=[];
  //   for(var note in notes)
  //   {
  //     mappedNotes.add(note.toJson());
  //   }
  //   box.put(notesKey,mappedNotes);
  //   print(mappedNotes);
  // }

  // @override
  // List<Take5TogetherModel>? getCachedTake5Together()
  // {
  //   final box = Boxes.getTakeFiveBox();
  //   if (box.get(notesKey) == null) {
  //     return null;
  //   } else {
  //     List<Take5TogetherModel>notes=[];
  //     for(var note in box.get(notesKey))
  //     {
  //       Map<String, dynamic> json =Map<String, dynamic>.from(note);
  //       notes.add(Take5TogetherModel.fromJson(json));
  //     }
  //     return notes;
  //   }
  // }
  // @override
  // Future<void> cacheTrip(Trip trip) async {
  //   final box = Boxes.getTakeFiveBox();
  //   box.put(tripKey, trip.toJson());
  //   print(box.get(tripKey));
  // }
  //
  // @override
  // Trip? getCachedTrip() {
  //   final box = Boxes.getTakeFiveBox();
  //   if (box.get(tripKey) == null) {
  //     return null;
  //   } else {
  //     Map<String, dynamic> json = Map<String, dynamic>.from(box.get(tripKey));
  //     return Trip.fromJson(json);
  //   }
  // }

  // @override
  // String cacheAllTripStepsModel(AllTripStepsModel allTripStepsModel) {
  //   final box = Boxes.getTakeFiveBox();
  //   box.put(collectionKey, allTripStepsModel.toJson());
  //   print(box.get(collectionKey));
  //   return AppStrings.saveDone;
  // }
  //
  // @override
  // AllTripStepsModel? getCachedAllTripStepsModel() {
  //   final box = Boxes.getTakeFiveBox();
  //   if (box.get(collectionKey) == null) {
  //     return null;
  //   } else {
  //     Map<String, dynamic> json =
  //     Map<String, dynamic>.from(box.get(collectionKey));
  //     return AllTripStepsModel.fromJson(json);
  //   }
  // }

  @override
  void clearCollection(){
    final box = Boxes.getStopModel();
    box.delete(stopModelKey);
  }
  //
  // @override
  // Future<void> cacheStartShowViolationsDateTime(DateTime? date) async {
  //   final box = Boxes.getStartShowViolationsDate();
  //   box.put(startShowViolationsDateKey ,date);
  //   print(box.get(startShowViolationsDateKey ));
  // }
  //
  // @override
  // Future<void> cacheStartPreCheckDateTime(DateTime? date) async {
  //   final box = Boxes.getStartPreCheckDate();
  //   box.put(startPreCheckDateKey,date);
  //   print(box.get(startPreCheckDateKey));
  // }

  // @override
  // DateTime? getCachedStartShowViolationsDateTime()
  // {
  //   final box = Boxes.getStartShowViolationsDate();
  //   if (box.get(startShowViolationsDateKey) == null) {
  //     return null;
  //   } else {
  //     return box.get(startShowViolationsDateKey);
  //   }
  // }
  //
  // @override
  // DateTime? getCachedStartPreCheckDateTime()
  // {
  //   final box = Boxes.getStartPreCheckDate();
  //   if (box.get(startPreCheckDateKey) == null) {
  //     return null;
  //   } else {
  //     return box.get(startPreCheckDateKey);
  //   }
  // }

  // @override
  // Future<void> cacheStartStepOneDateTime(DateTime? date) async {
  //   final box = Boxes.getStartStepOneDate();
  //   box.put(startStepOneDateKey,date);
  //   print(box.get(startStepOneDateKey));
  // }
  //
  // @override
  // DateTime? getCachedStartStepOneDateTime()
  // {
  //   final box = Boxes.getStartStepOneDate();
  //   if (box.get(startStepOneDateKey) == null) {
  //     return null;
  //   } else {
  //     return box.get(startStepOneDateKey);
  //   }
  // }
  //
  // @override
  // Future<void> cacheStartStepTwoDateTime(DateTime? date) async {
  //   final box = Boxes.getStartStepTwoDate();
  //   box.put(startStepTwoDateKey,date);
  //   print(box.get(startStepTwoDateKey));
  // }

  // @override
  // DateTime? getCachedStartStepTwoDateTime()
  // {
  //   final box = Boxes.getStartStepTwoDate();
  //   if (box.get(startStepTwoDateKey) == null) {
  //     return null;
  //   } else {
  //     return box.get(startStepTwoDateKey);
  //   }
  // }
}