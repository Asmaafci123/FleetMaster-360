import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/thems/app_colors.dart';
class FromToTruckIcon extends StatelessWidget {
  const FromToTruckIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 0.4,
          width: 15.w,
          color: AppColors.greyColor,
        ),
        SizedBox(
            width:  5.w
        ),
        CircleAvatar(
          backgroundColor:AppColors.mainColor ,
          radius: 14.r,
          child: Transform(
            transform: Matrix4.rotationY(3.14159),
            alignment: Alignment.center,
            child: Icon(
              Icons.fire_truck,
              color: Colors.white,
              size: 14.sp,
            ),
          ),
        ),
        SizedBox(
            width:  5.w
        ),
        Container(
          height: 0.4,
          width: 15.w,
          color: AppColors.greyColor,
        ),
        Icon(Icons.arrow_forward_ios_rounded, size: 12.sp),
      ],
    );
  }
}
