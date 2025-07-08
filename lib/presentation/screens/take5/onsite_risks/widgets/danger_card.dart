import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/data/models/onsite_risk_model/onsite_risk_model.dart';

import '../../../../../core/thems/app_colors.dart';
class DangerCard extends StatelessWidget {
  final OnSiteRiskModel onSiteRisk;
  final void Function()? onPressed;
  const DangerCard({super.key,required this.onSiteRisk,required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Color(0xFFf9f9f9),
      margin: EdgeInsets.symmetric(vertical: 10.h),
      child: ListTile(
        title: Text(onSiteRisk.name,
            style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.mainColor,
                fontFamily: "Almarai")),
        subtitle: Text(
            'طرق التعامل: ${onSiteRisk.waysToDealWithOnSiteRisk.join(',')}',
            style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.greyColor,
                fontFamily: "Almarai")),
        trailing: IconButton(
          icon: Icon(Icons.delete, color: AppColors.redColor),
          onPressed: onPressed,
        ),
      ),
    );
  }
}
