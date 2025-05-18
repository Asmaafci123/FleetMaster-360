import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/thems/app_colors.dart';
class TruckDetailsRow extends StatelessWidget {
  final IconData iconData;
  final String label;
  final String value;
  const TruckDetailsRow({super.key,required this.iconData,required this.label,required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        children: [
          Icon(iconData, color: AppColors.mainColor, size: 22.sp),
          SizedBox(width: 10.w),
          Text("$label:",
              style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Almarai",
                  color: AppColors.mainColor)),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(value,
                style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    fontFamily: "Almarai",
                    color: Colors.black54)),
          ),
        ],
      ),
    );
  }
}
