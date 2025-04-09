import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/presentation/screens/selected_sub_trip/widgets/trip_info_item.dart';
import 'package:fms/presentation/widgets/main_button.dart';

import '../../../core/thems/app_colors.dart';
import '../../widgets/custom_app_bar.dart';
import '../on_Road/widgets/divider.dart';

class TripDetailsPage extends StatefulWidget {
  static const routeName = 'TripDetailsPage';
  const TripDetailsPage({super.key});

  @override
  State<TripDetailsPage> createState() => _TripDetailsPageState();
}

class _TripDetailsPageState extends State<TripDetailsPage> {
  List<bool?> answers = List.filled(3, null);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar:CustomAppBar(title:"تفاصيل الرحلة",onMenuPressed:(){},onNotificationPressed:(){}),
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
              onPressed: () {
                showDialog(
                  context: context,
                  barrierDismissible: true,
                  builder: (context) {
                    return StatefulBuilder(
                      builder: (context, setState) {
                        return AlertDialog(
                          backgroundColor:Colors.white,
                          title: Center(
                            child: Text(
                              "استبيان الحالة الصحية",
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w700,
                                color: AppColors.mainColor,
                                fontFamily: "Almarai",
                              ),
                            ),
                          ),
                          content: SizedBox(
                            width: double.maxFinite,
                            child: Column(
                              mainAxisSize: MainAxisSize.min, // يمنع التمدد الزائد
                              children: [
                                SizedBox(
                                  height: 20.h,
                                ),
                                Row(
                                  children: [
                                    Spacer(),
                                    Text("نعم",
                                        style: TextStyle(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.black,
                                            fontFamily: "Almarai")),
                                    SizedBox(width: 28.w),
                                    Text("لا",
                                        style: TextStyle(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.black,
                                            fontFamily: "Almarai")),
                                    SizedBox(width: 18.w),
                                  ],
                                ),
                                SizedBox(height: 10.h),
                                ListView.separated(
                                  shrinkWrap: true, // حل المشكلة الرئيسية
                                  physics: NeverScrollableScrollPhysics(), // يمنع التمرير داخل الحوار
                                  separatorBuilder: (context, index) => SizedBox(height: 12.h),
                                  itemCount: 3,
                                  itemBuilder: (context, index) {
                                    return Row(
                                      children: [
                                        Expanded(
                                          flex: 15,
                                          child: Text(
                                            "${index + 1}.هل تناولت اي ادوية دون الرجوع الي الادارة الطبية ؟ ",
                                            style: TextStyle(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w700,
                                              color: Colors.black,
                                              fontFamily: "Almarai",
                                            ),
                                            maxLines: 8,
                                          ),
                                        ),
                                        Spacer(),
                                        Checkbox(
                                          checkColor: Colors.green, // لون علامة الصح
                                          fillColor: MaterialStateProperty.resolveWith<Color>(
                                                (states) {
                                              return Colors.white; // اللون الداخلي دائماً أبيض
                                            },
                                          ),
                                          side: MaterialStateBorderSide.resolveWith(
                                                (states) {
                                              if (answers[index] == true) {
                                                return BorderSide(color: Colors.green, width: 2.0); // تغيير لون الحدود عند التحديد
                                              }
                                              return BorderSide(color: Colors.grey, width: 1.0); // لون الحدود الافتراضي
                                            },
                                          ),
                                          value: answers[index] == true,
                                          onChanged: (value) {
                                            setState(() {
                                              answers[index] = true; // تسجيل "نعم"
                                            });
                                          },
                                        ),
                                        // SizedBox(width: 10.w),
                                        Checkbox(
                                          checkColor:AppColors.redColor, // لون علامة الصح
                                          fillColor: MaterialStateProperty.resolveWith<Color>(
                                                (states) {
                                              return Colors.white; // اللون الداخلي دائماً أبيض
                                            },
                                          ),
                                          side: MaterialStateBorderSide.resolveWith(
                                                (states) {
                                              if (answers[index] == false) {
                                                return BorderSide(color:AppColors.redColor, width: 2.0); // تغيير لون الحدود عند التحديد
                                              }
                                              return BorderSide(color: Colors.grey, width: 1.0); // لون الحدود الافتراضي
                                            },
                                          ),
                                          value: answers[index] == false,
                                          onChanged: (value) {
                                            setState(() {
                                              answers[index] = false; // تسجيل "لا"
                                            });
                                          },
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text("إلغاء",style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                                fontFamily: "Almarai",
                              )),
                            ),
                            ElevatedButton(
                              onPressed: () {

                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green, // تغيير لون الخلفية
                                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h), // تخصيص الحواف الداخلية
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.r), // زوايا مستديرة
                                ),
                              ),
                              child: Text("تأكيد",style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                                fontFamily: "Almarai",
                              ),),
                            ),
                          ],
                        );
                      },
                    );
                  },
                );
              },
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
                color: AppColors.mainColor,
                borderRadius: BorderRadius.circular(10.r)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TripInfoItem(
                  title: "الرحلة",
                  value: "321657",
                ),
                SizedBox(
                  width: 12.w,
                ),
                TripInfoDivider(
                //  color: AppColors.greyColor,
                  color: Colors.white,
                ),
                SizedBox(
                  width: 12.w,
                ),
                TripInfoItem(
                  title: "الحالة",
                  value: "قيد الانتظار",
                ),
                SizedBox(
                  width: 12.w,
                ),
                TripInfoDivider(
                  //  color: AppColors.greyColor,
                  color: Colors.white,
                ),
                SizedBox(
                  width: 12.w,
                ),
                TripInfoItem(
                  title: "الحمولة",
                  value: "اسمنت",
                ),
                SizedBox(
                  width: 12.w,
                ),
                TripInfoDivider(
                  //  color: AppColors.greyColor,
                  color: Colors.white,
                ),
                SizedBox(
                  width: 12.w,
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
