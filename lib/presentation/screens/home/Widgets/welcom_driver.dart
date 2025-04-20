import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/thems/app_colors.dart';
class WelComDriver extends StatelessWidget {
  final String driverName;
  const WelComDriver({super.key,required this.driverName});

  @override
  Widget build(BuildContext context) {
    return  Text(
      "مرحبًا، $driverName👋",
      style: TextStyle(
          fontSize: 22.sp,
          fontWeight: FontWeight.bold,
          color: AppColors.mainColor,
          fontFamily: "Almarai"),
    );
  }
}
