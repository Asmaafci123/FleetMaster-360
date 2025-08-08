import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
class AnswerWidget extends StatelessWidget {
  final String? firstAnswerName;
  final String? secondAnswerName;
  const AnswerWidget({super.key,required this.firstAnswerName,required this.secondAnswerName});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Spacer(),
        Text(
            firstAnswerName??"",
          style: TextStyles.font20Bold(
            context,
          ).copyWith(color: AppColors.primaryDark),),
        SizedBox(
          width: 38.w,
        ),
        Text(secondAnswerName??"",
          style: TextStyles.font20Bold(
            context,
          ).copyWith(color: AppColors.primaryDark),),
        SizedBox(
          width: 20.w,
        ),
      ],
    );
  }
}
