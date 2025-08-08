import 'package:flutter/material.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
class CancelButton extends StatelessWidget {
  final String title;
  final void Function()? onPressed;
  const CancelButton({super.key,required this.title,required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return  TextButton(
      onPressed: onPressed,
      child: Text(title,
        style: TextStyles.font24Medium(
          context,
        ).copyWith(color: AppColors.darkGray),),
    );
  }
}
