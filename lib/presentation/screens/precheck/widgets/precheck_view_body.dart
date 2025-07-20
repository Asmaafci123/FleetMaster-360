import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'custom_precheck_questions.dart';

class PreCheckViewBody extends StatelessWidget {
  const PreCheckViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 14.w),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.warning,
                  color: Colors.orangeAccent,
                  size: 24.sp,
                ),
                Expanded(
                  child: Text(
                    "يرجى التأكد من جميع عناصر السلامة قبل بدء الرحلة لضمان القيادة الآمنة.",
                    textAlign: TextAlign.center,
                    style: TextStyles.font20Regular(
                      context,
                    ).copyWith(color: AppColors.primaryDark),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            const Expanded(
              child: CustomPreCheckQuestions(),
            ),
          ],
        ),
      ),
    );
  }
}
