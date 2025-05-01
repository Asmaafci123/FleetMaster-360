import 'package:fms/data/models/risk_model/risk_model.dart';
import 'package:hive/hive.dart';

import '../models/stop_model/stop_model.dart';

class Boxes
{
  static Box<List<RiskModel>>getAllRisks()=>Hive.box<List<RiskModel>>('All Risks');
  static Box getStopModel()=>Hive.box<StopModel>('stop model');
}