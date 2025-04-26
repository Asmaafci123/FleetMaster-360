import 'dart:core';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/thems/app_colors.dart';
class WeightCard extends StatelessWidget {
  final IconData mainIcon;
      final String title;
          final String weightValue;
     final  IconData startIcon;
         final String startTime;
             final IconData endIcon;
                 final String endTime;
  final bool isCompleted;
  final bool isDisabled ;
  const WeightCard({super.key,
    required this.mainIcon,
    required this.title,
    required this.weightValue,
    required this.startIcon,
    required this.startTime,
    required this.endIcon,
    required this.endTime,
    required this.isCompleted,
    required this.isDisabled});

  @override
  Widget build(BuildContext context) {
    Color cardColor = isCompleted ? Colors.green[50]! : Colors.white;
    Color textColor = (isDisabled && !isCompleted) ? Colors.grey : AppColors.mainColor;
    Color iconColor = (isDisabled && !isCompleted) ? Colors.grey : AppColors.mainColor;
    double opacity = (isDisabled && !isCompleted) ? 0.5 : 1.0;
    return Opacity(
      opacity: opacity,
      child: Card(
        elevation: 10,
        color: cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
        shadowColor: AppColors.greyColor.withOpacity(0.2),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(mainIcon, color: iconColor, size: 26.sp),
                  SizedBox(width: 8.w),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                      fontFamily: "Almarai",
                    ),
                  ),
                  if (isCompleted) ...[
                    SizedBox(width: 8.w),
                    Icon(Icons.check_circle, color: Colors.green, size: 22.sp),
                  ]
                ],
              ),
              Divider(thickness: 1, color: AppColors.greyColor.withOpacity(0.5)),
              SizedBox(height: 8.h),

              // ✅ الوزن مع أيقونة ميزان
              Row(
                children: [
                  Icon(Icons.balance, color: iconColor, size: 24.sp),
                  SizedBox(width: 8.w),
                  Text(
                    weightValue,
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                      fontFamily: "Almarai",
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  Icon(startIcon, color: iconColor, size: 20.sp),
                  SizedBox(width: 5.w),
                  Flexible(
                    child: Text(
                      "بداية: $startTime",
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 16.sp, color: textColor, fontFamily: "Almarai"),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  Icon(endIcon, color: iconColor, size: 20.sp),
                  SizedBox(width: 5.w),
                  Flexible(
                    child: Text(
                      "نهاية: $endTime",
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 16.sp, color: textColor, fontFamily: "Almarai"),
                    ),
                  ),
                ],
              ),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     Expanded(
              //       child: Row(
              //         children: [
              //           Icon(startIcon, color: iconColor, size: 20.sp),
              //           SizedBox(width: 5.w),
              //           Flexible(
              //             child: Text(
              //               "بداية: $startTime",
              //               overflow: TextOverflow.ellipsis,
              //               style: TextStyle(fontSize: 16.sp, color: textColor, fontFamily: "Almarai"),
              //             ),
              //           ),
              //         ],
              //       ),
              //     ),
              //     SizedBox(width: 10.w),
              //     Expanded(
              //       child: Row(
              //         children: [
              //           Icon(endIcon, color: iconColor, size: 20.sp),
              //           SizedBox(width: 5.w),
              //           Flexible(
              //             child: Text(
              //               "نهاية: $endTime",
              //               overflow: TextOverflow.ellipsis,
              //               style: TextStyle(fontSize: 16.sp, color: textColor, fontFamily: "Almarai"),
              //             ),
              //           ),
              //         ],
              //       ),
              //     ),
              //   ],
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
