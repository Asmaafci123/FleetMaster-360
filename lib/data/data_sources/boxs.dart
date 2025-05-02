import 'package:fms/data/models/risk_model/risk_model.dart';
import 'package:fms/data/models/take5_data_model/take5_data_model.dart';
import 'package:hive/hive.dart';

import '../models/stop_model/stop_model.dart';

class Boxes
{
  static Box<List<RiskModel>>getAllRisks()=>Hive.box<List<RiskModel>>('All Risks');
  static Box getStopModel()=>Hive.box<StopModel>('stop model');

  static Box getTake5MasterDataModel()=>Hive.box<Take5DataModel>('take5 master data model');
}