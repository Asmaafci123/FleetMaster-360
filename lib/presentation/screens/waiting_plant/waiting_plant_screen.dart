import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../../core/thems/app_colors.dart';
import '../../widgets/custom_app_bar.dart';
class WaitingPlantScreen extends StatelessWidget {
  static const routeName = 'WaitingPlantScreen';
  const WaitingPlantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:CustomAppBar(title:'قيد الانتظار',onMenuPressed:(){},onNotificationPressed:(){}),
      body: Stack(
        children: [
          // Background Map (Placeholder)
          Positioned.fill(
            child: Opacity(
              opacity: 0.3,
              child: Image.asset(
                'assets/images/map_background.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Main Content
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Traffic Light Icon
              Icon(Icons.traffic, size: 100.sp, color: AppColors.redColor),
              SizedBox(height: 20.h),
              // Loading Animation
              SpinKitRing(
                color:AppColors.mainColor,
                size: 50.0.sp,
              ),
              SizedBox(height: 20.h),
              // Waiting Text
              Text(
                'يرجى الانتظار حتى تصبح جاهزًا للانطلاق...',
                style:TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Almarai",
                  color: AppColors.mainColor,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20.h),
              // Progress Bar
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.w),
                child: LinearProgressIndicator(
                  color: AppColors.mainColor,
                ),
              ),
              SizedBox(height: 30.h),
              // Car Icon
              Icon(Icons.directions_car, size: 80.sp, color:AppColors.mainColor),
              SizedBox(height: 30.h),
              // Action Button
              ElevatedButton(
                onPressed: () {
                  // Add action when the button is pressed
                },
                child: Text('إبدأ', style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Almarai",
                  color: AppColors.mainColor,
                )),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 10.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
