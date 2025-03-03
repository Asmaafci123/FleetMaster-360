import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/presentation/widgets/main_button.dart';

import '../../../core/thems/app_colors.dart';

class WeightDetailsPage extends StatelessWidget {
  static const routeName = 'WeightDetailsPage';
  const WeightDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text("تفاصيل الوزن",
            style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.mainColor,
                fontFamily: "Almarai")),
        actions: [
          IconButton(
            iconSize: 32.sp,
            padding: EdgeInsets.all(12.sp),
            icon: Icon(Icons.notifications_none_sharp,
                color: AppColors.mainColor),
            onPressed: () {
              // فتح الإعدادات
            },
          ),
        ],
        leading: IconButton(
          iconSize: 28.sp,
          padding: EdgeInsets.all(12.sp),
          icon: Icon(Icons.menu),
          onPressed: () {
            // Open drawer
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 20.h,horizontal: 16.w),
        child: Column(
          children: [
            Row(
              children: [
                Icon(Icons.info_outline, color: AppColors.mainColor, size: 24.sp),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    "فيما يلي تفاصيل الوزن القائم والوزن الفارغ، مع توقيت البداية والنهاية لكل وزن لضمان الدقة والمتابعة الفعالة.",
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.greyColor,
                      fontFamily: "Almarai",
                      height: 2
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Icon(Icons.info_outline, color: AppColors.mainColor, size: 24.sp),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    "تم الانتهاء من الوزن الفارغ ✅، يمكنك الآن بدء الوزن القائم.",
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.mainColor,
                      fontFamily: "Almarai",
                      height: 2,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            buildWeightCard(
                Icons.scale_outlined,
                "الوزن الفارغ",
                "12,000 كجم",
                Icons.access_time_outlined,
                "10:20 صباحًا",
                Icons.access_time_filled,
                "10:30 صباحًا",
                isCompleted: true // تمت عملية الوزن ✅
            ),
            SizedBox(height: 12.h),
            buildWeightCard(
                Icons.scale,
                "الوزن القائم",
                "لم يبدأ بعد",
                Icons.access_time_outlined,
                "--:--",
                Icons.access_time_filled,
                "--:--",
                isDisabled: true // غير نشط بعد
            ),
        Spacer(),
            MainButton(
              title: "التالي",
              onPressed: () {
                // تنفيذ الانتقال للصفحة التالية
              },
            ),
          ],
        ),
      ),
    );
  }
  Widget buildWeightCard(IconData mainIcon, String title, String weightValue,
      IconData startIcon, String startTime, IconData endIcon, String endTime,
      {bool isCompleted = false, bool isDisabled = false}) {

    Color cardColor = isCompleted ? Colors.green[50]! : Colors.white;
    Color textColor = isDisabled ? Colors.grey : AppColors.mainColor;
    Color iconColor = isDisabled ? Colors.grey : AppColors.mainColor;
    double opacity = isDisabled ? 0.5 : 1.0;

    return Opacity(
      opacity: opacity, // جعل الوزن القائم باهتاً
      child: Card(
        elevation: 10,
        color: cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
        shadowColor: AppColors.greyColor.withOpacity(0.2),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ✅ العنوان مع أيقونة
              Row(
                children: [
                  Icon(mainIcon, color: iconColor, size: 26.sp),
                  SizedBox(width: 8.w),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                      fontFamily: "Almarai",
                    ),
                  ),
                  if (isCompleted) ...[
                    SizedBox(width: 8.w),
                    Icon(Icons.check_circle, color: Colors.green, size: 22.sp),
                  ]
                ],
              ),
              Divider(thickness: 1, color: AppColors.greyColor.withOpacity(0.5)),
              SizedBox(height: 8.h),

              // ✅ الوزن مع أيقونة ميزان
              Row(
                children: [
                  Icon(Icons.balance, color: iconColor, size: 24.sp),
                  SizedBox(width: 8.w),
                  Text(
                    weightValue,
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                      fontFamily: "Almarai",
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.h),

              // ✅ توقيت البداية والنهاية مع أيقونات
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(startIcon, color: iconColor, size: 20.sp),
                      SizedBox(width: 5.w),
                      Text(
                        "بداية: $startTime",
                        style: TextStyle(fontSize: 16.sp, color: textColor),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(endIcon, color: iconColor, size: 20.sp),
                      SizedBox(width: 5.w),
                      Text(
                        "نهاية: $endTime",
                        style: TextStyle(fontSize: 16.sp, color: textColor),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }}
