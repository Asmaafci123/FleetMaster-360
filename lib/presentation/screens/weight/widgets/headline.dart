import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';

class HeadlineForWeight extends StatelessWidget {
  const HeadlineForWeight({super.key});

  @override
  Widget build(BuildContext context) {
    return  Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.info_outline,
            color: AppColors.textSecondary, size: 24.sp),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            "فيما يلي تفاصيل الوزن القائم والوزن الفارغ، مع توقيت البداية والنهاية لكل وزن لضمان الدقة والمتابعة الفعالة.",
              style: TextStyles.font18Regular(
                context,
              ).copyWith(color: AppColors.primaryDark)
          ),
        ),
      ],
    );
  }
}
