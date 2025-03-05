import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/thems/app_colors.dart';
import '../../on_Road/widgets/divider.dart';
class TimeUnit extends StatelessWidget {
  final int value;
  final String unit;
  final bool dividerFlag;
  const TimeUnit({super.key,required this.value,required this.unit,required this.dividerFlag});
  String convertToArabicNumbers(int number) {
    final arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    return number.toString().split('').map((digit) {
      return arabicDigits[int.parse(digit)];
    }).join();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              convertToArabicNumbers(value).padLeft(2, '٠'),
              style: TextStyle(
                fontSize: 40.sp,
                fontWeight: FontWeight.bold,
                fontFamily: "Almarai",
                color: AppColors.mainColor,
              ),
            ),
            dividerFlag ? SizedBox(width: 16.w) : SizedBox(),
            dividerFlag
                ? TripInfoDivider(
              color: AppColors.greyColor,
            )
                : SizedBox(),
          ],
        ),
        Text(
          unit,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.normal,
            fontFamily: "Almarai",
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
