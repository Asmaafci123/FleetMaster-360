import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/utils/app_styles.dart';
import '../../../../core/thems/app_colors.dart';
import '../../../../data/models/gas_station_model/gas_station_model.dart';
import '../../../../logic/on_road/on_road_cubit.dart';

class GasStations extends StatelessWidget {
  const GasStations({super.key});
  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<GasStationModel>(
      value: OnRoadCubit.get(context).selectedGasStation,
      decoration: InputDecoration(
        labelText: "اسم محطة البنزين",
        labelStyle: TextStyles.font18Medium(
          context,
        ).copyWith(color: AppColors.textSecondary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: AppColors.mainColor, width: 1.5.w),
        ),
        prefixIcon: Icon(Icons.local_gas_station),
      ),
      items: OnRoadCubit.get(context)
          .gasStations
          ?.map((station) => DropdownMenuItem(
                value: station,
                child: Text(station.name,style:  TextStyles.font18Medium(
                  context,
                ).copyWith(color: AppColors.textSecondary),),
              ))
          .toList(),
      onChanged: (value) {
        OnRoadCubit.get(context).changeSelectedGasStation(value!);
      },
      validator: (value) {
        if (value == null) {
          return 'الرجاء إدخال اسم محطة البنزين';
        }
        return null;
      },
    );
  }
}
