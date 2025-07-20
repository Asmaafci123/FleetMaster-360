import 'package:flutter/material.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';

class CustomJobSiteCardQuantitySummary extends StatelessWidget {
  final double? receivedQty;
  final double? remainQty;
  const CustomJobSiteCardQuantitySummary(
      {super.key, required this.receivedQty, required this.remainQty});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "تم التسليم : ",
              style: TextStyles.font18Medium(context).copyWith(
                color: AppColors.darkGrey,
              ),
            ),
            Text(
              "${receivedQty.toString()}  طن ",
              style: TextStyles.font18Medium(
                context,
              ).copyWith(color: AppColors.textPrimary),
            ),
          ],
        ),
       const  Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "المتبقى : ",
              style: TextStyles.font18Medium(context).copyWith(
                color: AppColors.darkGrey,
              ),
            ),
            Text(
              "${remainQty.toString()} طن",
              style: TextStyles.font18Medium(
                context,
              ).copyWith(color: AppColors.textPrimary),
            ),
          ],
        ),
      ],
    );
  }
}
