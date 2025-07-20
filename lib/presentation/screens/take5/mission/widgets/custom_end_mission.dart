import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';

class CustomEndMission extends StatelessWidget {
  final void Function()? onPressedYes;
  const CustomEndMission({super.key, required this.onPressedYes});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      icon: Icon(
        Icons.check_circle_outline,
        color: Colors.white,
        size: 25.sp,
      ),
      onPressed: () {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            backgroundColor: Colors.white,
            title: Center(
              child: Text(
                "تأكيد",
                style: TextStyles.font18Medium(
                  context,
                ).copyWith(color: AppColors.textPrimary),
              ),
            ),
            content: Text(
              "هل أنت متأكد من إنهاء المهمة؟",
              style: TextStyles.font18Medium(
                context,
              ).copyWith(color: AppColors.darkGrey),
            ),
            actions: [
              TextButton(
                child: Text(
                  "إلغاء",
                  style: TextStyles.font18Medium(
                    context,
                  ).copyWith(color: AppColors.redColor),
                ),
                onPressed: () => Navigator.pop(context),
              ),
              TextButton(
                onPressed: onPressedYes,
                child: Text(
                  "نعم",
                  style: TextStyles.font18Medium(
                    context,
                  ).copyWith(color: AppColors.success),
                ),
              ),
            ],
          ),
        );
      },
      label: Text(
        "انهاء المهمة",
        style: TextStyles.font20Medium(
          context,
        ).copyWith(color: Colors.white),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        padding: EdgeInsets.symmetric(vertical: 12.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
    );
  }
}
