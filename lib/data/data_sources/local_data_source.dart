

import 'package:fms/data/models/risk_model/risk_model.dart';
import 'package:fms/data/models/stop_model/stop_model.dart';
import 'package:fms/data/models/take5_data_model/take5_data_model.dart';

import '../../core/constants/keys.dart';
import 'boxs.dart';

abstract class LocalDataSource {

  Future<void> cacheStopStartTime(StopModel stopModel);
  StopModel?  getStopStartTime();


  Future<void> cacheTake5MasterData(Take5DataModel? take5DataModel);
  Take5DataModel?  getTake5MasterData();

   void clearCollection();


  Future<void> cacheAllRisks(List<RiskModel> allRisks);
  List<RiskModel>? getCachedAllRisks();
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
  Future<void> cacheAllRisks(List<RiskModel>allRisks ) async {
    final box = Boxes.getAllRisks();
    List<Map<String,dynamic>>mappedAllRisks=[];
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


  @override
  void clearCollection(){
    final box = Boxes.getStopModel();
    box.delete(stopModelKey);
  }
}