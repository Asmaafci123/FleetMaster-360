import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/data/models/sub_trip/sub_trip.dart';
import 'package:fms/presentation/screens/selected_sub_trip/sub_trip_details_screen.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../../core/thems/app_colors.dart';
class TripCard extends StatelessWidget {
  final  SubTripModel subTrip;
   const TripCard({super.key,required this.subTrip});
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
      case "لم يتم البدء بعد":
        return Colors.blue.shade300;
      case "جاى النقل":
        return Colors.green.shade300;
      case "تم التسليم":
        return Colors.teal.shade400;
      default:
        return Colors.grey.shade400; // لون افتراضي للحالات غير المحددة
    }
  }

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
                    padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 8.w),
                    child: Row(
                      children: [
                        Icon(FontAwesomeIcons.truckFast, color: AppColors.mainColor,size: 16.sp,),
                        SizedBox(
                          width: 2.w,
                        ),
                        Text(
                          subTrip.material??"",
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
                    padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 8.w),
                    child: Row(
                      children: [
                        Icon(FontAwesomeIcons.truckFast, color: AppColors.mainColor,size: 16.sp,),
                        SizedBox(
                          width: 2.w,
                        ),
                        Text(
                          "${ subTrip.quantity.toString()??""} طن",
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
                    color: getTripStatusColor(subTrip.status.toString()??""),// خلفية بلون مميز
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
                    padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 8.w),
                    child: Row(
                      children: [
                        getTripStatusIcon(subTrip.status.toString()??""),
                        SizedBox(width: 5.w),
                        Text(
                          subTrip.status.toString()??"",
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
                        subTrip.fromDate.toString()??"",
                        style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.greyColor,
                            fontFamily: "Almarai"),
                        maxLines: 3,
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        subTrip.fromAddress.toString()??"",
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
                        subTrip.toDate.toString()??"",
                        style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.greyColor,
                            fontFamily: "Almarai"),
                        maxLines: 3,
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        subTrip.toAddress.toString()??"",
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
              onPressed: subTrip.start!=1?null: () {
              Navigator.pushNamed(context, TripDetailsPage.routeName,arguments: int.parse(subTrip.tripId??""));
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
                  subTrip.start==0?"قيد الانتظار":subTrip.start==1?"ابدأ الرحلة":"الرحلة مكتملة",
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
