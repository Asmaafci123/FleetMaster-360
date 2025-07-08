import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/thems/app_colors.dart';

class NoTrips extends StatelessWidget {
  const NoTrips({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: 300.h,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              FontAwesomeIcons.truckFast,
              color: AppColors.darkGray,
              size: 50.sp,
            ),
            SizedBox(
              height: 20.h,
            ),
            Text("لا يوجد رحلات حاليا",
                style: TextStyles.font24Medium(
                  context,
                )),
            SizedBox(
              height: 20.h,
            ),
            Text("انتظر حتى تعيين رحلة جديدة",
                style: TextStyles.font24Medium(
                  context,
                )),
            SizedBox(
              height: 30.h,
            ),
          ],
        ),
      ),
    );
  }
}
