import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';

class Shipment extends StatelessWidget {
  const Shipment({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      color: Colors.white,
      shadowColor: AppColors.mainColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                      color: Color(0xFF6687BB),
                      borderRadius: BorderRadius.circular(20.r)),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 3.h, horizontal: 8.w),
                    child: Row(
                      children: [
                        Icon(Icons.fire_truck),
                        SizedBox(
                          width: 5.w,
                        ),
                        Text(
                          "123 ج ق ا",
                          style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                              fontFamily: "Almarai"),
                        ),
                      ],
                    ),
                  ),
                ),
                Spacer(),
                Container(
                  decoration: BoxDecoration(
                      color: Color(0xFF6687BB),
                      borderRadius: BorderRadius.circular(20.r)),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 3.h, horizontal: 8.w),
                    child: Row(
                      children: [
                        Icon(Icons.loop),
                        SizedBox(
                          width: 5.w,
                        ),
                        Text(
                          "تم الوصول..",
                          style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                              fontFamily: "Almarai"),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            Divider(
              indent: 0,
              endIndent: 0,
              color: AppColors.greyColor,
              thickness: 0.3,
            ),
            SizedBox(
              height: 10.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    Text(
                      "26/01/2015 4 م",
                      style: TextStyle(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.greyColor,
                          fontFamily: "Almarai"),
                    ),
                    SizedBox(
                      width: 100.w,
                      child: FittedBox(
                        child: Text(
                          "مصنع اسمنت اسيوط",
                          style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                              fontFamily: "Almarai"),
                        ),
                      ),
                    ),
                  ],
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
                Icon(Icons.arrow_forward_ios_rounded,size: 12.sp,),
                SizedBox(
                    width:  5.w
                ),
                Column(
                  children: [
                    Text(
                      "26/01/2015 4 م",
                      style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.greyColor,
                          fontFamily: "Almarai"),
                    ),
                    SizedBox(
                      width: 100.w,
                      child: FittedBox(
                        child: Text(
                          "مصنع اسمنت اسيوط",
                          style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                              fontFamily: "Almarai"),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            Divider(
              indent: 0,
              endIndent: 0,
              color: AppColors.greyColor,
              thickness: 0.3,
            ),
            SizedBox(
              height: 10.h,
            ),
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(8.r)),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 3.h, horizontal: 4.w),
                    child: Icon(Icons.numbers_sharp,size: 16.sp,),
                  ),
                ),
                SizedBox(
                  width: 5.w,
                ),
                SizedBox(
                  width: 50.w,
                  child: FittedBox(
                    child: Text(
                      "67321923",
                      style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                          fontFamily: "Almarai"),
                    ),
                  ),
                ),
                Spacer(),
                Container(
                  decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(8.r)),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 3.h, horizontal: 4.w),
                    child: Icon(Icons.network_cell,size: 16.sp,),
                  ),
                ),
                SizedBox(
                  width: 5.w,
                ),
                SizedBox(
                  width: 50.w,
                  child: FittedBox(
                    child: Text(
                      "توجد شبكة",
                      style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                          fontFamily: "Almarai"),
                    ),
                  ),
                ),
                Spacer(),
                Container(
                  decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(8.r)),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 3.h, horizontal: 4.w),
                    child: Row(
                      children: [
                        Icon(Icons.fire_truck_outlined,size: 16.sp,),
                        Icon(Icons.arrow_back,size: 16.sp,),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: 5.w,
                ),
                SizedBox(
                  width: 50.w,
                  child: FittedBox(
                    child: Text(
                      "الرجوع بحمولة",
                      style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                          fontFamily: "Almarai"),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
