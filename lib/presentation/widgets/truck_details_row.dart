import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/utils/app_styles.dart';
import '../../core/thems/app_colors.dart';
class TruckDetailsRow extends StatelessWidget {
  final IconData iconData;
  final String label;
  final String value;
  const TruckDetailsRow({super.key,required this.iconData,required this.label,required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        children: [
          Icon(iconData, color: AppColors.primaryDark, size: 22.sp),
          SizedBox(width: 10.w),
          Text("$label:",
            style: TextStyles.font20Medium(
              context,
            ).copyWith(color: AppColors.primaryDark),),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(value,
              style: TextStyles.font20Medium(
                context,
              ).copyWith(color: AppColors.darkGrey),),
          ),
        ],
      ),
    );
  }
}
