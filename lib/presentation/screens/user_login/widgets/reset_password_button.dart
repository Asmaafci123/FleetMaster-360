import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';

class ResetPasswordButton extends StatelessWidget {
  const ResetPasswordButton({super.key});

  @override
  Widget build(BuildContext context) {
    return   Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TextButton(
          onPressed: () {

          },
          child: Text(
            AppStrings.forgetPassword.tr(),
            style: TextStyles.font14Medium(
              context,
            ).copyWith(color: AppColors.darkGray),
          ),
        ),
      ],
    );
  }
}
