import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/thems/app_colors.dart';
class InfoList extends StatelessWidget {
  final int? answeredInternalCount;
  final int? totalCount;

  const InfoList({super.key ,required this.totalCount, this.answeredInternalCount});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.fire_truck_outlined,
          color: AppColors.redColor,
          size: 26.sp,
        ),
        SizedBox(
          width: 5.w,
        ),
        Text(
            'تمت الاجابة على $answeredInternalCount  من  $totalCount',
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 16.sp,
                fontWeight:
                FontWeight.w800,
                color: AppColors.redColor,
                fontFamily: "Almarai")),
      ],
    );
  }
}
