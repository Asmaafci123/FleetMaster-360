import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';

void showSessionExpiredDialog({
 required BuildContext context, required VoidCallback? onPressedOk,
})
{
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        contentPadding: EdgeInsets.zero,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 6,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              ),
            ),
            Flexible(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                child: Row(
                  children: [
                    Icon(Icons.warning_amber_rounded,
                        color: Colors.red, size: 28.sp),
                    SizedBox(width: 8.w),
                    Text(
                        "سيتم تسجيل الخروج",
                        style: TextStyles.font24Bold(
                          context,
                        ).copyWith(color:AppColors.primaryDark)
                    ),
                  ],
                ),
              ),
            ),
            Flexible(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Text(
                    'انتهت صلاحية تسجيل الدخول.\n'
                        'يرجى تسجيل الخروج ثم إعادة الدخول لتحديث بيانات الأمان.',
                    style: TextStyles.font18Medium(
                      context,
                    ).copyWith(color: Colors.black45),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children: [
                  Icon(Icons.error_outline, color: AppColors.redColor, size: 20.sp),
                  SizedBox(width: 6.w),
                  Expanded(
                    child: Text(
                      'قد تفقد الوصول لبعض البيانات إذا لم تسجّل الدخول مجددًا!',
                      style: TextStyles.font18Medium(
                        context,
                      ).copyWith(color: AppColors.redColor),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    onPressedOk?.call();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF1A9B91), // primaryColor
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                      'تسجيل خروج',
                      style: TextStyles.font20Medium(
                        context,
                      ).copyWith(color: Colors.white)
                  ),
                ),
              ),
            )
          ],
        ),
      );
    },
  );
}