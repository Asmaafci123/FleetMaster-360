import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
class PlaceHolder extends StatelessWidget {
  const PlaceHolder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(Icons.local_shipping,
            size: 80.sp, color: Colors.grey[400]), // أيقونة تعبيرية
        SizedBox(height: 10.h),
        Text(
          "لم يتم اختيار شاحنة بعد",
          style: TextStyles.font14Medium(
            context,
          ).copyWith(color: AppColors.darkGrey),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
