import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/constants/app_assets.dart';
import '../../core/thems/app_colors.dart';

class PoweredByCEMEX extends StatelessWidget {
  const PoweredByCEMEX({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Powered by",
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.mainColor,
                fontFamily: "Almarai"),
            // style: TextStyle(
            //     color: AppColors.mainColor,
            //     fontSize: 18.sp,
            //     fontWeight: FontWeight.bold
            // ),
          ),
          Image.asset(
            AppAssets.cemexLogo,
            height: 35.h,
            fit: BoxFit.cover,
          )
        ],
      ),
    );
  }
}
