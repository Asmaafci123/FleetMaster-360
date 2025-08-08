import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';

class TripNumber extends StatelessWidget {
  const TripNumber({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "عدد الرحلات",
          style: TextStyles.font18Regular(
            context,
          ).copyWith(color: Colors.orange[300]),
        ),
        SizedBox(
          height: 4.h,
        ),
        Text(
          AppConstants.currentParentTrip?.subTrips?.length.toString() ?? "",
          style: TextStyles.font18Regular(
            context,
          ).copyWith(color: Colors.orange[300]),
        ),
      ],
    );
  }
}
