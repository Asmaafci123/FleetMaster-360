import 'package:flutter/material.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';

class ParentTipInfo extends StatelessWidget {
  final String info;
  const ParentTipInfo({super.key, required this.info});

  @override
  Widget build(BuildContext context) {
    return Text(info,
        style: TextStyles.font20Medium(
          context,
        ).copyWith(color: AppColors.primaryDark));
  }
}
