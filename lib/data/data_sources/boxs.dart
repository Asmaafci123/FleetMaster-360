import 'package:fms/data/models/risk_model/risk_model.dart';
import 'package:hive/hive.dart';

class Boxes
{
  static Box<List<RiskModel>>getAllRisks()=>Hive.box<List<RiskModel>>('All Risks');

}