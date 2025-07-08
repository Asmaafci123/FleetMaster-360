import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'custom_truck_login_form_body.dart';

class TruckLoginViewBody extends StatelessWidget {
  const TruckLoginViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'سجل بيانات الشاحنة:',
            style: TextStyles.font24Medium(
              context,
            ).copyWith(color: AppColors.primaryDark),
          ),
          SizedBox(height: 10.h),
          CustomTruckLoginFormBody()
        ],
      ),
    );
  }
}
