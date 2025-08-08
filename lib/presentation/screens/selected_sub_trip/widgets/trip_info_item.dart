import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
class TripInfoItem extends StatelessWidget {
  final String title;
  final String value;
  const TripInfoItem({super.key,required this.value,required this.title});

  @override
  Widget build(BuildContext context) {
    return  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(title, style: TextStyles.font14Medium(
          context,
        ).copyWith(color: AppColors.textPrimary),),
        SizedBox(
          height: 4.h,
        ),
        Text(value,  style: TextStyles.font18Medium(
          context,
        ).copyWith(color: AppColors.textPrimary),),
      ],
    );
  }
}
