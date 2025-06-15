import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/logic/home/home_states.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/firebase/push_notification.dart';
import '../../../injection_container.dart';
import '../../../logic/home/home_cubit.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../helper.dart';
import '../../widgets/custom_drawer.dart';
import '../notification/notification_screen.dart';
import 'Widgets/no_trips.dart';
import 'Widgets/parent_trip.dart';
import 'Widgets/welcom_driver.dart';

class TripsScreen extends StatefulWidget {
  static const routeName = 'TripsScreen';
  const TripsScreen({super.key});

  @override
  State<TripsScreen> createState() => _TripsScreenState();
}

class _TripsScreenState extends State<TripsScreen> {

  @override
  void initState()
  {
    super.initState();
    PushNotificationService.init(context);
    HomeCubit.get(context).getTrips();
  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeStates>(
      listener: (context, state) {
        if (state is GetTripsFail) {
          if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
            showMessageDialog(
                context: context,
                isSucceeded: false,
                message: state.message,
                onPressedOk: () {
                  logOut(context,false);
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
      },
      builder: (context, state) {
        var _cubit = HomeCubit.get(context);
        return Scaffold(
          backgroundColor: Colors.white,
          drawer: CustomDrawer(),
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
              Stack(
                children: [
                  IconButton(
                    iconSize: 32.sp,
                    padding: EdgeInsets.all(12.sp),
                    icon: Icon(Icons.notifications_none_sharp,
                        color: AppColors.mainColor),
                    onPressed: () {
                      Navigator.of(context)
                          .pushNamed(NotificationScreen.routeName);
                    },
                  ),
                  if ( AppConstants.userUnSeenNotificationCount> 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 4.w,vertical: 4.w),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        constraints: BoxConstraints(
                          minWidth: 20.w,
                          minHeight: 20.w,
                        ),
                        child: Text(
                          '${ AppConstants.userUnSeenNotificationCount}',
                          style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              fontFamily: "Almarai",
                              height: 2),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              )
            ],
            leading: Builder(builder: (context) {
              return IconButton(
                iconSize: 28.sp,
                padding: EdgeInsets.all(12.sp),
                icon: Icon(Icons.menu),
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              );
            }),
          ),
          body: state is GetTripsLoading
              ? Scaffold(
                  backgroundColor: Color(0xFFF9F9F9),
                  body: Center(
                    child: CircularProgressIndicator(
                      color: AppColors.mainColor,
                    ),
                  ),
                )
              : Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                  child: SizedBox.expand(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        WelComDriver(
                          driverName: AppConstants.userModel?.userName ?? "",
                        ),
                        SizedBox(
                          height: 5.h,
                        ),
                        _cubit.currentTrips.isNotEmpty
                            ? Expanded(
                                child: ListView.separated(
                                  separatorBuilder: (context, index) =>
                                      SizedBox(
                                    height: 5.h,
                                  ),
                                  //   padding: EdgeInsets.symmetric(vertical: 10.h,horizontal: 16.h),
                                  itemCount: _cubit.currentTrips.length,
                                  itemBuilder: (context, index) {
                                    return ParentTrip(
                                        trip: _cubit.currentTrips[index]);
                                  },
                                ),
                              )
                            : NoTrips()
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }
}
