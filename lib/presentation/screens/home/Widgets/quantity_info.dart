import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/thems/app_colors.dart';

class QuantityInfo extends StatelessWidget {
  final String quantity;
  const QuantityInfo({super.key,required this.quantity});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: AppColors.lightBlue,
          borderRadius: BorderRadius.circular(12.r)),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 6.w),
        child: Row(
          children: [
            Icon(FontAwesomeIcons.truckFast, color: AppColors.mainColor,size: 14.sp,),
            SizedBox(
              width: 2.w,
            ),
            Text(
              quantity,
              style: TextStyle(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.mainColor,
                  fontFamily: "Almarai"),
            ),
          ],
        ),
      ),
    );
  }
}
