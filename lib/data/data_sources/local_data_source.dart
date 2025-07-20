import 'package:fms/data/models/answered_take5_questions/answered_take5_questions.dart';
import 'package:fms/data/models/location_model/location_model.dart';
import 'package:fms/data/models/onsite_risk_model/onsite_risk_model.dart';
import 'package:fms/data/models/risk_model/risk_model.dart';
import 'package:fms/data/models/stop_model/stop_model.dart';
import 'package:fms/data/models/take5_data_model/take5_data_model.dart';
import 'package:fms/data/models/un_loading_model/un_loading_model.dart';
import '../../core/constants/keys.dart';
import 'boxs.dart';

abstract class LocalDataSource {

  Future<void> cacheStopStartTime(StopModel stopModel);
  StopModel?  getStopStartTime();


  Future<void> cacheTake5MasterData(Take5DataModel? take5DataModel);
  Take5DataModel?  getTake5MasterData();

  Future<void> cacheTake5Step1StartDateTime(DateTime? start);
  Future<DateTime?> getTake5Step1StartDateTime();

  Future<void> cacheTake5Step1FalseId(AnsweredTake5QuestionsModel? answeredTake5QuestionsModel);
  AnsweredTake5QuestionsModel?  getTake5Step1FalseId();


  Future<void> cacheTake5OnSiteRisks(List<OnSiteRiskModel>onSiteRisks);
  List<OnSiteRiskModel>?  getTake5OnSiteRisks();

  Future<void> cacheTake5EndOperation(Take5OperationModel? take5UnLoadingModel);
  Take5OperationModel?  getTake5EndOperation();

  Future<void> cacheTake5StartOperation(Take5OperationModel? take5StartOperationModel);
  Take5OperationModel?  getTake5StartOperation();

  Future<void> cacheTake5Step2StartDateTime(DateTime? start);
  Future<DateTime?>  getTake5Step2StartDateTime();

  Future<void> cacheTake5Step2FalseId(AnsweredTake5QuestionsModel? answeredTake5QuestionsModel);
  AnsweredTake5QuestionsModel?  getTake5Step2FalseId();


  Future<void> cacheSelectedLocation(LocationModel? selectedLocation);
  LocationModel? getSelectedLocation();


  Future<void> cachePlantLocation(LocationModel? plantLocation);
  LocationModel? getPlantLocation();
  void clearPlantLocation();


  Future<void> cacheTake5Step(String? step);
  String? getTake5Step();


  void clearTake5();

   void clearCollection();


  Future<void> cacheAllRisks(List<RiskModel> allRisks);
  List<RiskModel>? getCachedAllRisks();


  Future<void> cacheFuelScreen(String? screenName);
  String? getFuelScreen();
  void clearFuelScreen();

  Future<void> cacheLoadingUnLoadingStartTime(DateTime? start);
  Future<DateTime?> getLoadingUnLoadingStartTime();

}

class LocalDataSourceImpl implements LocalDataSource {

  @override
  Future<void>cacheStopStartTime(StopModel stopModel) async {
    final box = Boxes.getStopModel();
    await box.put(stopModelKey, stopModel);
  }

  @override
  StopModel? getStopStartTime() {
    final box = Boxes.getStopModel();
    return box.get(stopModelKey);
  }


  @override
  Future<void>cacheTake5MasterData(Take5DataModel? take5DataModel) async {
    final box = Boxes.getTake5MasterDataModel();
    await box.put(take5MasterDataModelKey,take5DataModel);
  }


  @override
  Take5DataModel?  getTake5MasterData() {
    final box = Boxes.getTake5MasterDataModel();
    return box.get(take5MasterDataModelKey);
  }


  @override
  Future<void> cacheTake5Step1StartDateTime(DateTime? start)async
  {
    final box = Boxes.getTake5Step1StartDateTime();
    await box.put(take5Step1StartTimeKey,start);
  }
  @override
  Future<DateTime?> getTake5Step1StartDateTime()async
  {
    final box = Boxes.getTake5Step1StartDateTime();
    return box.get(take5Step1StartTimeKey);
  }


  @override
  Future<void> cacheTake5Step1FalseId(AnsweredTake5QuestionsModel? answeredTake5QuestionsModel)async
  {
    final box = Boxes.getTake5Step1FalseIds();
    await box.put(take5Step1FalseIdsKey,answeredTake5QuestionsModel);
  }

  @override
  AnsweredTake5QuestionsModel?  getTake5Step1FalseId() {
    final box = Boxes.getTake5Step1FalseIds();
    return box.get(take5Step1FalseIdsKey);
  }


  @override
  Future<void> cacheTake5OnSiteRisks(List<OnSiteRiskModel>?onSiteRisks)async
  {
    final box = Boxes.getTake5OnSiteRisks();
    print(onSiteRisks);
    return box.put(take5OnSiteRisksKey,onSiteRisks);
  }

  @override
  List<OnSiteRiskModel>? getTake5OnSiteRisks() {
    final box = Boxes.getTake5OnSiteRisks();
    final rawList = box.get(take5OnSiteRisksKey);

    if (rawList == null) return null;
    return List<OnSiteRiskModel>.from(rawList);
  }


  @override
  Future<void> cacheTake5StartOperation(Take5OperationModel? take5StartOperationModel)async
  {
    final box = Boxes.getTake5StartOperation();
    await box.put(take5StartOperationKey,take5StartOperationModel);
  }

  @override
  Take5OperationModel?  getTake5StartOperation()
  {
    final box = Boxes.getTake5StartOperation();
    return box.get(take5StartOperationKey);
  }

  @override
  Future<void> cacheTake5EndOperation(Take5OperationModel? take5EndOperationModel)async
  {
    final box = Boxes.getTake5EndOperation();
    await box.put(take5EndOperationKey,take5EndOperationModel);
  }

  @override
  Take5OperationModel?  getTake5EndOperation()
  {
    final box = Boxes.getTake5EndOperation();
    return box.get(take5EndOperationKey);
  }

  @override
  Future<void> cacheTake5Step2StartDateTime(DateTime? start)async
  {
    final box = Boxes.getTake5Step2StartDateTime();
    await box.put(take5Step2StartTimeKey,start);
  }


  @override
  Future<DateTime?> getTake5Step2StartDateTime()async
  {
    final box = Boxes.getTake5Step2StartDateTime();
    return box.get(take5Step2StartTimeKey);
  }

  @override
  Future<void> cacheLoadingUnLoadingStartTime(DateTime? start) async
  {
    final box = Boxes.getLoadingUnLoadingStartDateTime();
    await box.put(takeLoadingUnLoadingStartTimeKey,start);
  }
  @override

  Future<DateTime?> getLoadingUnLoadingStartTime()async
  {
    final box = Boxes.getLoadingUnLoadingStartDateTime();
    return box.get(takeLoadingUnLoadingStartTimeKey);
  }

  @override
  Future<void> cacheTake5Step2FalseId(AnsweredTake5QuestionsModel? answeredTake5QuestionsModel)async
  {
    final box = Boxes.getTake5Step2FalseIds();
    await box.put(take5Step2FalseIdsKey,answeredTake5QuestionsModel);
  }

  @override
  AnsweredTake5QuestionsModel?  getTake5Step2FalseId() {
    final box = Boxes.getTake5Step2FalseIds();
    return box.get(take5Step2FalseIdsKey);
  }
  @override
  Future<void> cacheSelectedLocation(LocationModel? selectedLocation)async
  {
    final box = Boxes.getSelectedLocation();
    await box.put(selectedLocationKey,selectedLocation);
  }
  @override
  LocationModel? getSelectedLocation()
  {
    final box = Boxes.getSelectedLocation();
    return box.get(selectedLocationKey);
  }

  @override
  Future<void> cachePlantLocation(LocationModel? plantLocation)async
  {
    final box = Boxes.getPlantLocation();
    await box.put(selectedPlantKey,plantLocation);
  }

  @override
  LocationModel? getPlantLocation()
  {
    final box = Boxes.getPlantLocation();
    return box.get(selectedPlantKey);
  }

  @override
  void clearPlantLocation(){
    final box = Boxes.getPlantLocation();
    box.delete(selectedPlantKey);
  }

  @override
  Future<void> cacheAllRisks(List<RiskModel>allRisks ) async {
    final box = Boxes.getAllRisks();
    List<Map<String,dynamic>>mappedAllRisks=[];
    box.put(allRisksKey,allRisks);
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


  @override
  void clearTake5(){
    final box = Boxes.getTake5Step1StartDateTime();
    final box1 = Boxes.getTake5Step1FalseIds();
    final box2 = Boxes.getTake5StartOperation();
    final box3 = Boxes.getTake5EndOperation();
    final box4 = Boxes.getTake5Step2StartDateTime();
    final box5 = Boxes.getTake5Step2FalseIds();
    final box6= Boxes.getTake5Step();
    final box7=Boxes.getTake5MasterDataModel();
    final box8=Boxes.getSelectedLocation();
    final box9=Boxes.getLoadingUnLoadingStartDateTime();
    final box10=Boxes.getLoadingUnLoadingStartDateTime();
    box.delete(take5Step1StartTimeKey);
    box1.delete(take5Step1FalseIdsKey);
    box2.delete(take5StartOperationKey);
    box3.delete(take5EndOperationKey);
    box4.delete(take5Step2StartTimeKey);
    box5.delete(take5Step2FalseIdsKey);
    box6.delete(take5StepKey);
    box7.delete(take5MasterDataModelKey);
    box8.delete(selectedLocationKey);
    box9.delete(takeLoadingUnLoadingStartTimeKey);
    box10.delete(takeLoadingUnLoadingStartTimeKey);
  }

  @override
  void clearCollection(){
    final box = Boxes.getStopModel();
    box.delete(stopModelKey);
  }

  @override
  Future<void> cacheTake5Step(String? step)async
  {
    final box = Boxes.getTake5Step();
    await box.put(take5StepKey,step);
  }
  @override
  String? getTake5Step()
  {
    final box = Boxes.getTake5Step();
    return box.get(take5StepKey);
  }

  @override
  Future<void> cacheFuelScreen(String? screenName)async
  {
    final box = Boxes.getFuelScreen();
    await box.put(fuelScreenKey,screenName);
  }

  @override
  String? getFuelScreen()
  {
    final box = Boxes.getFuelScreen();
    return box.get(fuelScreenKey);
  }

  @override
  void clearFuelScreen()
  {
    final box = Boxes.getFuelScreen();
    box.delete(fuelScreenKey);
  }
}