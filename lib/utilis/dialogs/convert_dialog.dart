import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/presentation/screens/home/home_screen.dart';

showConvertTripDialog({
  required BuildContext context,
}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      backgroundColor: Colors.white,
      title: Row(
        children: [
          Icon(Icons.route, color: Colors.orange, size: 30.sp),
          SizedBox(width: 8.w),
          Text(
            'تم تغيير مسار الرحلة!',
            style: TextStyles.font20Medium(context)
                .copyWith(color: AppColors.redColor),
          ),
        ],
      ),
      content: Text(
        'يرجى مراجعة المسار الجديد قبل الاستمرار.',
        style: TextStyles.font18Medium(context).copyWith(color: Colors.black),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => TripsScreen()),
              (Route<dynamic> route) => false,
            );
          },
          child: Text(
            'عرض المسار',
            style: TextStyles.font20Medium(context)
                .copyWith(color: AppColors.primaryColor),
          ),
        ),
      ],
    ),
  );
}
