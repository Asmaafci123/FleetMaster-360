import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/main_button.dart';
import '../../widgets/truck_details_row.dart';
class TruckLogout extends StatelessWidget {
  const TruckLogout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
          title: "تفاصيل الشاحنة",
          onMenuPressed: () {},
          onNotificationPressed: () {}),
      body: Column(
        children: [
          Card(
            elevation: 3,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius:
              BorderRadius.circular(12.r),
            ),
            child: Padding(
              padding: EdgeInsets.all(16.0.w),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  TruckDetailsRow(
                      iconData:  Icons.local_shipping,
                      label:   'رقم الشاحنة',
                      value:AppConstants.installedTruck?.truckNumber ??
                          ""),
                  TruckDetailsRow(
                      iconData:Icons.check_circle,
                      label:    'الحالة',
                      value:AppConstants.installedTruck?.truckStatus ??
                          ""),
                  TruckDetailsRow(
                      iconData: Icons.access_time,
                      label:   'آخر فحص',
                      value:AppConstants.installedTruck?.truckLastCheck ??
                          ""),
                  TruckDetailsRow(
                      iconData:Icons.location_on,
                      label:   'الموقع',
                      value:AppConstants.installedTruck?.truckLastLocation ??
                          ""),
                ],
              ),
            ),
          ),
          Spacer(),
          MainButton(
            title: "تسجيل خروج للشاحنة",
            onPressed: () {

            },
          ),
        ],
      ),
    );
  }
}
