import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/utils/app_styles.dart';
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
      color: AppColors.primaryLight,
      margin: EdgeInsets.symmetric(vertical: 10.h),
      child: ListTile(
        title: Text(onSiteRisk.name,
            style: TextStyles.font20Medium(
              context,
            ).copyWith(color: AppColors.primaryDark) ),
        subtitle: Text(
            'طرق التعامل: ${onSiteRisk.waysToDealWithOnSiteRisk.join(',')}',
            style: TextStyles.font18Medium(
              context,
            ).copyWith(color: AppColors.primaryDark) ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: AppColors.redColor),
          onPressed: onPressed,
        ),
      ),
    );
  }
}
