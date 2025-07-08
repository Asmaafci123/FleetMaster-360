import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_assets.dart';
class CustomLogo extends StatelessWidget {
  const CustomLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
          alignment: Alignment.center,
          height: 120.w,
          width:120.w,
          child: Image.asset(
            AppAssets.appLogo,
            fit: BoxFit.contain,
          )),
    );
  }
}
