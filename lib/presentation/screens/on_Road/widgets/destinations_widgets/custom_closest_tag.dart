import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/utils/app_styles.dart';
class CustomClosestTag extends StatelessWidget {
  const CustomClosestTag({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.green,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15.r),
            bottomRight: Radius.circular(15.r),
          ),
        ),
        padding: EdgeInsets.symmetric(
            horizontal: 8.w, vertical: 4.h),
        child: Text(
          "الأقرب لموقعك",
          style: TextStyles.font18Medium(
            context,
          ).copyWith(color: Colors.white),
        ),
      ),
    );
  }
}
