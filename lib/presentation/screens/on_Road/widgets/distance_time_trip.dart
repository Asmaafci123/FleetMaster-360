import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/utils/app_styles.dart';

class DistanceTimeTrip extends StatelessWidget {
  final String title;
  final String value;
  const DistanceTimeTrip({super.key, required this.value, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyles.font14Regular(
            context,
          ).copyWith(color: Colors.white),
        ),
        SizedBox(
          height: 4.h,
        ),
        Text(
          value,
          style: TextStyles.font18Regular(
            context,
          ).copyWith(color: Colors.white),
        ),
      ],
    );
  }
}
