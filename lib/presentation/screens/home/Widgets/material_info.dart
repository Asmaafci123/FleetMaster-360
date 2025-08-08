import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/thems/app_colors.dart';
class MaterialInfo extends StatelessWidget {
  final String material;
  const MaterialInfo({super.key,required this.material});

  @override
  Widget build(BuildContext context) {
    return  Container(
      decoration: BoxDecoration(
          color: AppColors.primaryLight,
          borderRadius: BorderRadius.circular(12.r)),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical:8.h, horizontal: 8.w),
        child: Text(
          material,
          style: TextStyles.font14Medium(
            context,
          ).copyWith(color: AppColors.textPrimary),
        ),
      ),
    );
  }
}
