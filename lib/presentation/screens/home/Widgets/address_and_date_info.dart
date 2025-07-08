import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/utils/app_styles.dart';

import '../../../../core/thems/app_colors.dart';
class AddressAndDateInfo extends StatelessWidget {
  final String date;
  final String address;
  const AddressAndDateInfo({super.key,required this.date,required this.address});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90.w,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            date,
            style: TextStyles.font14Medium(
              context,
            ).copyWith(color: AppColors.textPrimary),
            textAlign: TextAlign.center,
          ),
          SizedBox(
            height: 4.h,
          ),
          Text(
            address,
            style: TextStyles.font18Medium(
              context,
            ).copyWith(color: AppColors.textPrimary),
            maxLines: 3,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
