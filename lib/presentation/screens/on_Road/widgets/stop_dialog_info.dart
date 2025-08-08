import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
class StopDialogInfo extends StatelessWidget {
  final String title;
  final String value;
  const StopDialogInfo({super.key,required this.title,required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyles.font18Medium(
              context,
            ).copyWith(color: AppColors.textSecondary),
          ),
          SizedBox(width: 5.w),
          Expanded(
            child: Text(
              value,
              style: TextStyles.font20Medium(
                context,
              ).copyWith(color: AppColors.primaryDark),
            ),
          ),
        ],
      ),
    );
  }
}
