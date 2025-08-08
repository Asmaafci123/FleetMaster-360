import 'package:flutter/material.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
class ConfirmButton extends StatelessWidget {
  final String title;
  final void Function()? onPressed;
  const ConfirmButton({super.key,required this.onPressed,required this.title});

  @override
  Widget build(BuildContext context) {
    return    TextButton(
      onPressed:onPressed,
      child: Text(title,
        style: TextStyles.font24Medium(
          context,
        ).copyWith(color: AppColors.success),),
    );
  }
}
