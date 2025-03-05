import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/presentation/selected_sub_trip/widgets/trip_info_item.dart';
import 'package:fms/presentation/widgets/main_button.dart';

import '../../core/thems/app_colors.dart';
import '../screens/on_Road/widgets/distance_time_trip.dart';
import '../screens/on_Road/widgets/divider.dart';

class TripDetailsPage extends StatelessWidget {
  static const routeName = 'TripDetailsPage';
  const TripDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text("تفاصيل الرحلة",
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
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildTripInfo(),
            Flexible(flex: 1, child: SizedBox(height: 5.h)),
            Text(
                ''
                'الوجهات (2)',
                style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.mainColor,
                    fontFamily: "Almarai")),
            SizedBox(height: 5.h),
            Flexible(
              flex: 13,
              child: Scrollbar(
                thumbVisibility: true, // يظهر دائمًا
                thickness: 6, // سمك المؤشر
                radius: Radius.circular(12.r),
                child: ListView.builder(
                    physics: BouncingScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: 2,
                    itemBuilder: (context, index) {
                      return buildDestinationDetails();
                    }),
              ),
            ),
            Spacer(),
            MainButton(
              title: "ابدأ الرحلة",
              onPressed: () {},
            )
          ],
        ),
      ),
    );
  }

  Widget buildTripInfo() {
    return Padding(
      padding: EdgeInsets.all(12.0.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // infoRow(Icons.date_range, 'تاريخ الرحلة', '25 فبراير 2025'),
          // infoRow(Icons.flag, 'حالة الرحلة', 'نشطة'),
          // infoRow(Icons.confirmation_number, 'رقم الرحلة الكبيرة', '12345'),
          // infoRow(Icons.confirmation_number, 'رقم الرحلة الصغيرة', '6789'),
          // infoRow(Icons.directions_car, 'رقم العربية', 'مظهر'),
          // infoRow(Icons.work, 'الحمولة', 'أسمنت'),
          // infoRow(Icons.line_weight, 'الكمية', '100 طن')
          // Row(
          //   children: [
          //     Icon(Icons.confirmation_num, color:AppColors.greyColor, size: 22.sp),
          //     SizedBox(
          //       width: 10.w,
          //     ),
          //     Text(
          //       "رقم الرحلة:12345",
          //       style: TextStyle(
          //           fontSize: 18.sp,
          //           fontWeight: FontWeight.bold,
          //           color: AppColors.mainColor,
          //           fontFamily: "Almarai"),
          //     ),
          //   ],
          // ),
          // SizedBox(
          //   height: 10.h,
          // ),
          // Row(
          //   children: [
          //     Icon(Icons.inventory, color:AppColors.greyColor, size: 22.sp),
          //     SizedBox(
          //       width: 10.w,
          //     ),
          //     Text(
          //       "الحمولة : اسمنت",
          //       style: TextStyle(
          //           fontSize: 18.sp,
          //           fontWeight: FontWeight.bold,
          //           color: AppColors.mainColor,
          //           fontFamily: "Almarai"),
          //     ),
          //   ],
          // ),
          // SizedBox(
          //   height: 10.h,
          // ),
          // Row(
          //   children: [
          //     Icon(Icons.inventory, color:AppColors.greyColor, size: 22.sp),
          //     SizedBox(
          //       width: 10.w,
          //     ),
          //     Text(
          //       "الكمية : 100 طن",
          //       style: TextStyle(
          //           fontSize: 18.sp,
          //           fontWeight: FontWeight.bold,
          //           color: AppColors.mainColor,
          //           fontFamily: "Almarai"),
          //     ),
          //   ],
          // ),
          Container(
            height: 80,
            decoration: BoxDecoration(
                color: Color(0xFF2A2D40),
                borderRadius: BorderRadius.circular(10.r)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TripInfoItem(
                  title: "الرحلة",
                  value: "321657",
                ),
                SizedBox(
                  width: 20.w,
                ),
                TripInfoDivider(
                  color: AppColors.greyColor,
                ),
                SizedBox(
                  width: 20.w,
                ),
                TripInfoItem(
                  title: "الحمولة",
                  value: "اسمنت",
                ),
                SizedBox(
                  width: 20.w,
                ),
                TripInfoDivider(
                  color: AppColors.greyColor,
                ),
                SizedBox(
                  width: 20.w,
                ),
                TripInfoItem(
                  title: "الكمية",
                  value: "100 طن",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDestinationDetails() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
      child: Card(
        color: Colors.white,
        elevation: 8,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('تفاصيل الوجهة',
                  style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.mainColor,
                      fontFamily: "Almarai")),
              Divider(),
              Text('بيانات العميل',
                  style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.mainColor,
                      fontFamily: "Almarai")),
              SizedBox(height: 5.h),
              infoRow(Icons.person, 'الاسم', 'أحمد محمود' * 4),
              infoRow(Icons.phone, 'رقم موبايل', '01023456743'),

              Divider(),

              /// بيانات المستلم
              Text('بيانات المستلم',
                  style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.mainColor,
                      fontFamily: "Almarai")),
              SizedBox(height: 5.h),
              infoRow(Icons.person, 'الاسم', 'أحمد محمود' * 4),
              infoRow(Icons.phone, 'رقم موبايل', '----'),

              Divider(),

              /// بيانات إضافية عن الشحنة
              infoRow(Icons.location_on, 'الوجهة', 'القاهرة' * 4),
              infoRow(Icons.line_weight, 'الكمية', '50 طن'),
              infoRow(Icons.category, 'نوع المنتج', 'مهندس' * 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget infoRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child:
          // Text(
          //   value,
          //   softWrap: true, // يسمح للنص بالانتقال إلى سطر جديد عند الحاجة
          //   overflow: TextOverflow.visible, // يضمن عرض النص بالكامل
          //   style: TextStyle(
          //     fontSize: 18.sp,
          //     fontWeight: FontWeight.w500,
          //     color: AppColors.greyColor,
          //     fontFamily: "Almarai",
          //   ),
          // ),
          Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.mainColor, size: 24.sp),
          SizedBox(width: 8.w),
          // Expanded(
          //   flex: 2,
          //   child: Text(
          //     title,
          //     style: TextStyle(
          //       fontSize: 18.sp,
          //       fontWeight: FontWeight.w500,
          //       color: AppColors.mainColor,
          //       fontFamily: "Almarai",
          //     ),
          //   ),
          // ),

          Expanded(
            flex: 3,
            child: Text(
              value,
              softWrap: true,
              overflow: TextOverflow.visible,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.greyColor,
                fontFamily: "Almarai",
              ),
            ),
          ),
        ],
      ),
    );
  }
}
