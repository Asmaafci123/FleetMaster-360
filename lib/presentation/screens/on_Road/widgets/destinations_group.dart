import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';

class DestinationsGroup extends StatelessWidget {
  const DestinationsGroup({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      child: SizedBox(
        height: 300.h,
        child: ListView.builder(
            itemCount: 3,
            itemBuilder: (context, index) {
              return Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
                color: Colors.white,
                elevation: 10,
                margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "احمد محمود",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Almarai",
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text("📍 القاهرة ",
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.grey[700],
                            fontWeight: FontWeight.w700,
                            fontFamily: "Almarai",
                          )),
                      SizedBox(height: 8.h),
                      ...["01026751344", "01099200491"].map((phone) => Row(
                            children: [
                              Icon(Icons.phone, size: 16, color: Colors.green),
                              SizedBox(width: 6),
                              Text(phone,
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontFamily: "Almarai",
                                  )),
                            ],
                          )),
                      Divider(
                        color: AppColors.greyColor,
                        thickness: 0.35,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("📦 المادة: اسمنت ",
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontFamily: "Almarai",
                              )),
                          Text("🔢 الكمية: 50 طن",
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                fontFamily: "Almarai",
                              )),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
      ),
    );
  }
}
