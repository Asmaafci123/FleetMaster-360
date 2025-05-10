import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:fms/logic/on_road/on_road_cubit.dart';
import 'package:fms/logic/on_road/on_road_state.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/thems/app_colors.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../widgets/custom_app_bar.dart';
import '../splsh/splash-screen.dart';

class WaitingPlantScreen extends StatelessWidget {
  static const routeName = 'WaitingPlantScreen';
  const WaitingPlantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OnRoadCubit, OnRoadStates>(
      listener: (context, state) {
        // TODO: implement listener

        if(state is LeavePlantLoading)
          {
            loadingAlertDialog(context);
          }
        if(state is LeavePlantFail)
          {
            if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
              showMessageDialog(
                  context: context,
                  isSucceeded: false,
                  message: state.message,
                  onPressedOk: () {
                    // logOut(context);
                  });
            } else {
              showMessageDialog(
                context: context,
                isSucceeded: false,
                message: state.message,
                //onPressedOk: () => Navigator.pop(context),
              );
            }
          }
        if(state is LeavePlantSuccess)
          {
            Navigator.pushNamedAndRemoveUntil(
              context,
              SplashWidget.routeName,
              (Route<dynamic> route) => false, // أو شرط معين
            );
          }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: CustomAppBar(
              title: 'قيد الانتظار',
              onMenuPressed: () {},
              onNotificationPressed: () {}),
          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Traffic Light Icon
              Icon(Icons.traffic, size: 100.sp, color: AppColors.redColor),
              SizedBox(height: 20.h),
              // Loading Animation
              SpinKitRing(
                color: AppColors.mainColor,
                size: 50.0.sp,
              ),
              SizedBox(height: 20.h),
              // Waiting Text
              Text(
                'يرجى الانتظار حتى تصبح جاهزًا للانطلاق...',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Almarai",
                  color: AppColors.mainColor,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20.h),
              // Progress Bar
              // Padding(
              //   padding: EdgeInsets.symmetric(horizontal: 40.w),
              //   child: LinearProgressIndicator(
              //     color: AppColors.mainColor,
              //   ),
              // ),
              SizedBox(height: 30.h),
              // Car Icon
              Icon(Icons.directions_car,
                  size: 80.sp, color: AppColors.mainColor),
              SizedBox(height: 30.h),
              // Action Button
              ElevatedButton(
                onPressed: () {
                  // Navigator.pushNamedAndRemoveUntil(
                  //   context,
                  //   SplashWidget.routeName,
                  //   (Route<dynamic> route) => false, // أو شرط معين
                  // );

                  OnRoadCubit.get(context).leavePlant();
                },
                child: Text('إبدأ',
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Almarai",
                      color: AppColors.mainColor,
                    )),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding:
                      EdgeInsets.symmetric(horizontal: 40.w, vertical: 10.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
