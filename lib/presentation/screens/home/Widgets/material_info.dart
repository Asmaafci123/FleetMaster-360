import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/thems/app_colors.dart';
class MaterialInfo extends StatelessWidget {
  final String material;
  const MaterialInfo({super.key,required this.material});

  @override
  Widget build(BuildContext context) {
    return  Container(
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
              material,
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
