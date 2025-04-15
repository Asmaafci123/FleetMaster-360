import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/thems/app_colors.dart';
class SubTripInfoWidget extends StatelessWidget {
  final  IconData icon;
  final String title;
  final String value;
  const SubTripInfoWidget({super.key,required this.icon,required this.value,required this.title });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child:
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.mainColor, size: 24.sp),
          SizedBox(width: 8.w),
          Expanded(
            flex: 3,
            child: Text(
              value,
              softWrap: true,
              overflow: TextOverflow.visible,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.greyColor,
                fontFamily: "Almarai",
              ),
            ),
          ),
        ],
      ),
    );
  }
}
