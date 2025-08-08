import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';

class CustomJobSiteCardInfo extends StatelessWidget {
  final Widget? icon;
  final String? value;
  const CustomJobSiteCardInfo({
    super.key,
    required this.value,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (icon != null) ...[
          SizedBox(
            height: 20.sp,
            width: 20.sp,
            child: icon!,
          ),
          SizedBox(width: 5.w),
        ],
        Expanded(
          child: Text(
            (value?.isNotEmpty ?? false) ? value! : "_______",
            style: TextStyles.font18Medium(context).copyWith(
              color: AppColors.textPrimary,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines:5,
          ),
        ),
      ],
    );
  }
}
