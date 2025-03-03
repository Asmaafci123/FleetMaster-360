import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/data/models/truck_model/truck_model.dart';
import 'package:fms/logic/truck_installations/truck_states.dart';
import '../../data/repositories/app_rep.dart';

class TruckCubit extends Cubit<TruckStates> {
  static TruckCubit get(context) => BlocProvider.of(context);
  final AppRepository appRepository;

  TruckCubit({required this.appRepository}) : super(InitialTruckState());
 // List<String> trucks = ['ABC123', 'XYZ789', 'LMN456'];
  List<TruckModel> trucks =[
    TruckModel(
        truckNumber: 'ABC123',
        truckId:"1",
        truckStatus: "فى الصيانة",
        truckLocationLat: 12.12,
        truckLocationLong: 13.13,
      truckLastCheck:'قبل ساعة' ,
      truckLastLocation: 'القاهرة'
    ),
    TruckModel(
        truckNumber: 'XYZ789',
        truckId:"2",
        truckStatus: "فى الصيانة",
        truckLocationLat: 12.12,
        truckLocationLong: 13.13,
        truckLastCheck:'قبل ساعة' ,
        truckLastLocation: 'القاهرة'
    ),
    TruckModel(
        truckNumber: 'LMN456',
        truckId:"2",
        truckStatus: "فى الصيانة",
        truckLocationLat: 12.12,
        truckLocationLong: 13.13,
        truckLastCheck:'قبل ساعة' ,
        truckLastLocation: 'القاهرة'
    ),
  ];
  TruckModel? currentTruck;
  void changeSelectedTruck(TruckModel? truck) {
    currentTruck=truck;
    emit(ChangeCurrentTruckSuccess());
  }
}
