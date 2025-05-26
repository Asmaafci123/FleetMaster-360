import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/thems/app_colors.dart';
class EndEmptyWeightHint extends StatelessWidget {
  const EndEmptyWeightHint({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.info_outline,
            color: AppColors.mainColor, size: 24.sp),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            "تم الانتهاء من الوزن الفارغ ✅، يمكنك الآن بدء الوزن القائم.",
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.mainColor,
              fontFamily: "Almarai",
              height: 2,
            ),
          ),
        ),
      ],
    );
  }
}
