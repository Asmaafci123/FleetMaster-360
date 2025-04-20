import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/thems/app_colors.dart';
class ParentTipInfo extends StatelessWidget {
  final String info;
  const ParentTipInfo({super.key,required this.info});

  @override
  Widget build(BuildContext context) {
    return   Text(
     info,
      style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.bold,
          color: AppColors.mainColor,
          fontFamily: "Almarai"),
    );
  }
}
