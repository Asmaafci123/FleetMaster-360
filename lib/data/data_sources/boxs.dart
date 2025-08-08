import 'package:fms/data/models/answered_take5_questions/answered_take5_questions.dart';
import 'package:fms/data/models/location_model/location_model.dart';
import 'package:fms/data/models/risk_model/risk_model.dart';
import 'package:fms/data/models/take5_data_model/take5_data_model.dart';
import 'package:fms/data/models/un_loading_model/un_loading_model.dart';
import 'package:hive/hive.dart';

import '../models/stop_model/stop_model.dart';

class Boxes
{
  static Box<List<RiskModel>>getAllRisks()=>Hive.box<List<RiskModel>>('All Risks');
  static Box getStopModel()=>Hive.box<StopModel>('stop model');

  static Box getTake5MasterDataModel()=>Hive.box<Take5DataModel>('take5 master data model');

  static Box getTake5Step1StartDateTime()=>Hive.box<DateTime>('take5 step1 start Date Time');
  static Box getTake5Step1FalseIds()=>Hive.box<AnsweredTake5QuestionsModel>('take5 step1 false ids');

  static Box getTake5OnSiteRisks()=>Hive.box('take5 onSite risks');
  static Box getTake5EndOperation()=>Hive.box<Take5OperationModel>('end operation');
  static Box getTake5StartOperation()=>Hive.box<Take5OperationModel>('start operation');
  static Box getTake5Step2StartDateTime()=>Hive.box<DateTime>('take5 step2 start Date Time');
  static Box getTake5Step2FalseIds()=>Hive.box<AnsweredTake5QuestionsModel>('take5 step2 false ids');
  static Box getSelectedLocation()=>Hive.box<LocationModel>('selected location');
  static Box getPlantLocation()=>Hive.box<LocationModel>('plant location');
  static Box getTake5Step()=>Hive.box('take5 step');
  static Box getFuelScreen()=>Hive.box('fuel screen');

  static Box getLoadingUnLoadingStartDateTime()=>Hive.box<DateTime>('take5 loading unloading start Date Time');
}