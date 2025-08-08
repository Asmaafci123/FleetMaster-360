import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/utils/app_styles.dart';

import '../../../../core/thems/app_colors.dart';
class EndEmptyWeightHint extends StatelessWidget {
  const EndEmptyWeightHint({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.info_outline,
            color: AppColors.mainColor, size: 24.sp),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            "تم الانتهاء من الوزن الفارغ ✅، يمكنك الآن بدء الوزن القائم.",
              style: TextStyles.font18Regular(
                context,
              ).copyWith(color: AppColors.primaryDark)
          ),
        ),
      ],
    );
  }
}
