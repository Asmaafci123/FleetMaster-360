import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../widgets/custom_drawer.dart';
import 'Widgets/trip_card.dart';

class TripsScreen extends StatelessWidget {
  static const routeName = 'TripsScreen';
  final List<TripStep> steps = [
    TripStep("القاهرة ← الإسكندرية", "10:00 AM - 2:00 PM", [
      StepDetail("نقطة البداية", "10:00 AM"),
      StepDetail("التوقف في طنطا", "11:30 AM"),
      StepDetail("الوصول إلى الإسكندرية", "2:00 PM"),
    ]),
    TripStep("الإسكندرية ← بورسعيد", "3:00 PM - 6:00 PM", [
      StepDetail("المغادرة من الإسكندرية", "3:00 PM"),
      StepDetail("محطة استراحة", "4:30 PM"),
      StepDetail("الوصول إلى بورسعيد", "6:00 PM"),
    ]),
  ];

  TripsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      drawer:const CustomDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Image(
          image: AssetImage(
            "assets/logo/app_bar_logo.png",
          ),
          height: 110.h,
          width: 160.w,
          fit: BoxFit.fill,
        ),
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
        leading: Builder(
          builder: (context) {
            return IconButton(
              iconSize: 28.sp,
              padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 2.w),
              icon: Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          }
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "مرحبًا، احمد محمود 👋",
              style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.mainColor,
                  fontFamily: "Almarai"),
            ),
            SizedBox(height: 10.h),
            Expanded(
              child: ListView.separated(
                separatorBuilder: (context, index) => SizedBox(
                  height: 5.h,
                ),
                //   padding: EdgeInsets.symmetric(vertical: 10.h,horizontal: 16.h),
                itemCount: steps.length,
                itemBuilder: (context, index) {
                  return NewTripCard(trip: steps[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NewTripCard extends StatelessWidget {
  final TripStep trip;
  const NewTripCard({super.key, required this.trip});
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 10.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      elevation: 5,
      // color: Colors.white,
      color: Color(0xFFfaf9fb),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.confirmation_num, color:AppColors.greyColor, size: 22.sp),
                SizedBox(
                  width: 10.w,
                ),
                Text(
                  "رقم الرحلة:12345",
                  style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.mainColor,
                      fontFamily: "Almarai"),
                ),
              ],
            ),
            SizedBox(
             height: 5.h,
            ),
            Row(
              children: [
                Icon(
                  FontAwesomeIcons.truckFast,
                  color:AppColors.greyColor,
                  size: 20.sp,
                ),
                SizedBox(
                  width: 10.w,
                ),
                Text(
                  "رقم الشاحنة : 123ع س د ",
                  style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.mainColor,
                      fontFamily: "Almarai"),
                ),
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            Divider(
              thickness: 1,
              color: AppColors.greyColor,
            ),
            SizedBox(
              height: 10.h,
            ),
            Column(
              children: trip.steps
                  .map((step) => Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            children: [
                              CircleAvatar(
                                radius: 6.r,
                                backgroundColor: AppColors.mainColor,
                              ),
                              Container(
                                width: 2,
                                height: 215.h,
                                color: AppColors.mainColor,
                              ),
                            ],
                          ),
                          SizedBox(width: 300.w, child: TripCard()),
                        ],
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class TripStep {
  final String title;
  final String time;
  final List<StepDetail> steps;

  TripStep(this.title, this.time, this.steps);
}

class StepDetail {
  final String name;
  final String time;

  StepDetail(this.name, this.time);
}
