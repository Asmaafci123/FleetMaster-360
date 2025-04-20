import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/thems/app_colors.dart';
class NoTrips extends StatelessWidget {
  const NoTrips({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            FontAwesomeIcons.truckFast,
            color: AppColors.greyColor,
            size: 50.sp,
          ),
          SizedBox(
            height: 20.h,
          ),
          Text(
            "لا يوجد رحلات حاليا",
            style: TextStyle(
                color: Colors.black,
                fontSize: 30.sp,
                fontWeight: FontWeight.w600,
                fontFamily: "Almarai"),
          ),
          SizedBox(
            height: 20.h,
          ),
          Text(
            "انتظر حتى تعيين رحلة جديدة",
            style: TextStyle(
                color: AppColors.greyColor,
                fontSize: 30.sp,
                fontWeight: FontWeight.w600,
                fontFamily: "Almarai"),
          ),
          SizedBox(
            height: 30.h,
          ),
        ],
      ),
    );
  }
}
