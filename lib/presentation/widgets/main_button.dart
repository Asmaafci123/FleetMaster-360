import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/utils/app_styles.dart';
import '../../core/constants/app_assets.dart';
import '../../core/thems/app_colors.dart';

class MainButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String title;
  final Color? backgroundColor;
  final double? width;
  const MainButton(
      {Key? key,
      this.onPressed,
      required this.title,
      this.backgroundColor,
      this.width})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: width ?? double.infinity,
        child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: backgroundColor ?? AppColors.primaryColor,
              padding: EdgeInsets.symmetric(vertical: 14.h),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r)),
            ),
            onPressed: onPressed,
            child: Text(
              title,
              style: TextStyles.font20Medium(
                context,
              ).copyWith(color: Colors.white),
            )),
      ),
    );
  }
}
