import 'package:flutter/material.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';

class WelComDriver extends StatelessWidget {
  final String driverName;
  const WelComDriver({super.key, required this.driverName});

  @override
  Widget build(BuildContext context) {
    return Text("مرحبًا، $driverName 👋",
        style: TextStyles.font24Medium(
          context,
        ).copyWith(color: AppColors.primaryDark));
  }
}
