import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'Widgets/trip_details.dart';

class HomeScreen extends StatelessWidget {
  static const routeName = 'HomeScreen';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Image(image: AssetImage("assets/logo/app_bar_logo.png",),height: 110.h,width: 160.w,fit: BoxFit.fill,),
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
          padding: EdgeInsets.symmetric(vertical: 10.h,horizontal:2.w),
          icon: Icon(Icons.menu),
          onPressed: () {
            // Open drawer
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:EdgeInsets.symmetric(vertical: 16.h,horizontal: 16.w),
          child:TripDetails(),
        ),
      ),
    );
  }
}
