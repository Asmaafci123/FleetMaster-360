import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';

class Headline extends StatelessWidget {
  final String title;
  final IconData icon;
  const Headline({super.key,required this.title,required this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
            padding: EdgeInsets.symmetric(horizontal:4.w, vertical: 4.h),
            decoration: BoxDecoration(
              color:AppColors.primaryLight,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(icon,color: AppColors.primaryColor,size: 20.sp,)),
        SizedBox(
          width: 5.w,
        ),
        Expanded(
          child: AutoSizeText(
            title,
            maxLines: 1,
            minFontSize: 12,
            style: TextStyles.font20Medium(context).copyWith(
              color: AppColors.textPrimary,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
