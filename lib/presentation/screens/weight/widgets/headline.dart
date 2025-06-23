import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';

class HeadlineForWeight extends StatelessWidget {
  const HeadlineForWeight({super.key});

  @override
  Widget build(BuildContext context) {
    return  Row(
      children: [
        Icon(Icons.info_outline,
            color: AppColors.mainColor, size: 24.sp),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            "فيما يلي تفاصيل الوزن القائم والوزن الفارغ، مع توقيت البداية والنهاية لكل وزن لضمان الدقة والمتابعة الفعالة.",
            style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.greyColor,
                fontFamily: "Almarai",
                height: 2),
          ),
        ),
      ],
    );
  }
}
