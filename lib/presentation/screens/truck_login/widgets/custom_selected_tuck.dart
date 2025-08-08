import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/data/models/truck_model/truck_model.dart';
import 'package:fms/presentation/widgets/truck_details_row.dart';
class CustomSelectedTuck extends StatelessWidget {
  final TruckModel selectedTruck;
  const CustomSelectedTuck({super.key,required this.selectedTruck});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0.w),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            TruckDetailsRow(
                iconData: Icons.local_shipping,
                label: 'رقم الشاحنة',
                value: selectedTruck.truckNumber ??
                    ""),
            TruckDetailsRow(
                iconData: Icons.check_circle,
                label: 'الحالة',
                value:selectedTruck.truckStatus ??
                    ""),
            TruckDetailsRow(
                iconData: Icons.access_time,
                label: 'آخر فحص',
                value: selectedTruck.truckLastCheck ??
                    ""),
            TruckDetailsRow(
                iconData: Icons.location_on,
                label: 'الموقع',
                value: selectedTruck.truckLastLocation ??
                    ""),
          ],
        ),
      ),
    );
  }
}
