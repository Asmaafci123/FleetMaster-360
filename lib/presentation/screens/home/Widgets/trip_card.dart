import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/thems/app_colors.dart';
class TripCard extends StatelessWidget {
   TripCard({super.key});
  Icon getTripStatusIcon(String status) {
    switch (status) {
      case "جاري النقل":
        return Icon(Icons.local_shipping, color: Colors.white, size: 18.sp);
      case "تم الوصول":
        return Icon(Icons.location_on,  color: Colors.white,  size: 18.sp);
      case "تم التسليم":
        return Icon(Icons.check_circle, color: Colors.white, size: 18.sp);
      case "جارٍ التنفيذ":
        return Icon(Icons.loop, color:Colors.white , size: 18.sp);
      case "يوجد تأخير":
        return Icon(Icons.warning, color: Colors.white, size: 18.sp);
      default:
        return Icon(Icons.help_outline, color: Colors.white, size: 18.sp);
    }
  }

  Color getTripStatusColor(String status) {
    switch (status) {
      case "جاري النقل":
        return Colors.blue.shade300;
      case "تم الوصول":
        return Colors.green.shade300;
      case "تم التسليم":
        return Colors.teal.shade400;
      case "جارٍ التنفيذ":
        return Colors.orange.shade300;
      case "يوجد تأخير":
        return Colors.red.shade400;
      default:
        return Colors.grey.shade400; // لون افتراضي للحالات غير المحددة
    }
  }
  List<bool?> answers = List.filled(3, null);
  Widget tripStatusWidget(String status) {
    return Container(
      decoration: BoxDecoration(
        color: getTripStatusColor(status), // تغيير اللون بناءً على الحالة
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: getTripStatusColor(status).withOpacity(0.5),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 12.w),
        child: Row(
          children: [
            getTripStatusIcon(status), // أيقونة تتغير مع الحالة
            SizedBox(width: 5.w),
            Text(
              status,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontFamily: "Almarai",
              ),
            ),
          ],
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      color: Colors.white,
    //  color: Color(0xFFf2f5f7),
     // color: Colors.grey[100],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 16.h),
        child: Column(
          children: [
            Row(
             // mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  decoration: BoxDecoration(
                      color: Color(0xFFd3e3fd),
                      borderRadius: BorderRadius.circular(12.r)),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
                    child: Row(
                      children: [
                        Icon(FontAwesomeIcons.truckFast, color: AppColors.mainColor,size: 16.sp,),
                        SizedBox(
                          width: 5.w,
                        ),
                        Text(
                          "اسمنت",
                          style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w700,
                              color: AppColors.mainColor,
                              fontFamily: "Almarai"),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: 5.w,
                ),
                Container(
                  decoration: BoxDecoration(
                      color: Color(0xFFd3e3fd),
                      borderRadius: BorderRadius.circular(12.r)),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
                    child: Row(
                      children: [
                        Icon(FontAwesomeIcons.truckFast, color: AppColors.mainColor,size: 16.sp,),
                        SizedBox(
                          width: 5.w,
                        ),
                        Text(
                          "100 طن",
                          style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w700,
                              color: AppColors.mainColor,
                              fontFamily: "Almarai"),
                        ),
                      ],
                    ),
                  ),
                ),
                Spacer(),
                Container(
                  decoration: BoxDecoration(
                    color: getTripStatusColor("يوجد تأخير"),// خلفية بلون مميز
                    borderRadius: BorderRadius.circular(12.r),
                    boxShadow: [  // إضافة ظل لتمييزه
                      BoxShadow(
                        color: getTripStatusColor("يوجد تأخير").withOpacity(0.5),
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 12.w),
                    child: Row(
                      children: [
                        getTripStatusIcon("تم الوصول"),
                        SizedBox(width: 5.w),
                        Text(
                          "يوجد تأخير",
                          style: TextStyle(
                            fontSize: 14.sp, // حجم خط أكبر
                            fontWeight: FontWeight.bold, // خط عريض
                            color: Colors.white, // لون نص مميز
                            fontFamily: "Almarai",
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Column(
                    children: [
                      Text(
                        "2/10/2025",
                        style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.greyColor,
                            fontFamily: "Almarai"),
                        maxLines: 3,
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        "مصنع اسمنت اسيوط",
                        style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                            fontFamily: "Almarai"),
                        maxLines: 3,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                SizedBox(
                    width:  5.w
                ),
                Container(
                  height: 0.4,
                  width: 15.w,
                  color: AppColors.greyColor,
                ),
                SizedBox(
                    width:  5.w
                ),
                CircleAvatar(
                  backgroundColor:AppColors.mainColor ,
                  radius: 14.r,
                  child: Transform(
                    transform: Matrix4.rotationY(3.14159),
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.fire_truck,
                      color: Colors.white,
                      size: 14.sp,
                    ),
                  ),
                ),
                SizedBox(
                    width:  5.w
                ),
                Container(
                  height: 0.4,
                  width: 15.w,
                  color: AppColors.greyColor,
                ),
                Icon(Icons.arrow_forward_ios_rounded, size: 12.sp),
                SizedBox(width: 5.w),
                Flexible(
                  child: Column(
                    children: [
                      Text(
                        "2/10/2025",
                        style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.greyColor,
                            fontFamily: "Almarai"),
                        maxLines: 3,
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        "مصنع اسمنت اسيوط",
                        style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                            fontFamily: "Almarai"),
                        maxLines: 3,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            ElevatedButton(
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
                                Navigator.pop(context);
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
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.mainColor,
                padding: EdgeInsets.symmetric(vertical: 12.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
              child: Center(
                child:Text(
                  "ابدأ الرحلة",
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                    fontFamily: "Almarai",
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
