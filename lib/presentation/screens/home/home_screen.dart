import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/logic/home/home_states.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_strings.dart';
import '../../../data/models/trip_model/trip_model.dart';
import '../../../injection_container.dart';
import '../../../logic/home/home_cubit.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../widgets/custom_drawer.dart';
import 'Widgets/trip_card.dart';

class TripsScreen extends StatelessWidget {
  static const routeName = 'TripsScreen';
  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<HomeCubit>()..getTrips(),
      child: BlocConsumer<HomeCubit, HomeStates>(
        listener: (context, state) {
          if(state is GetTripsFail)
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
              leading: Builder(builder: (context) {
                return IconButton(
                  iconSize: 28.sp,
                  padding:
                      EdgeInsets.symmetric(vertical: 10.h, horizontal: 2.w),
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
                          Text(
                            "مرحبًا، ${AppConstants.userModel?.userName ?? ""} 👋",
                            style: TextStyle(
                                fontSize: 24.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.mainColor,
                                fontFamily: "Almarai"),
                          ),
                          SizedBox(height: 10.h),
                          // _cubit.currentTrips.isNotEmpty
                          //     ? Expanded(
                          //         child: ListView.separated(
                          //           separatorBuilder: (context, index) =>
                          //               SizedBox(
                          //             height: 5.h,
                          //           ),
                          //           //   padding: EdgeInsets.symmetric(vertical: 10.h,horizontal: 16.h),
                          //           itemCount: _cubit.currentTrips.length,
                          //           itemBuilder: (context, index) {
                          //             return NewTripCard(
                          //                 trip: _cubit.currentTrips[index]);
                          //           },
                          //         ),
                          //       )
                          //     :
                          Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        FontAwesomeIcons.truckFast,
                                        color: AppColors.greyColor,
                                        size: 50.sp,
                                      ),
                                      SizedBox(
                                        height: 20.h,
                                      ),
                                      Text(
                                        "لا يوجد رحلات حاليا",
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 30.sp,
                                            fontWeight: FontWeight.w600,
                                            fontFamily: "Almarai"),
                                      ),
                                      SizedBox(
                                        height: 20.h,
                                      ),
                                      Text(
                                        "انتظر حتى تعيين رحلة جديدة",
                                        style: TextStyle(
                                            color: AppColors.greyColor,
                                            fontSize: 30.sp,
                                            fontWeight: FontWeight.w600,
                                            fontFamily: "Almarai"),
                                      ),
                                      SizedBox(
                                        height: 30.h,
                                      ),
                                    ],
                                  ),
                                )
                        ],
                      ),
                    ),
                  ),
          );
        },
      ),
    );
  }
}

class NewTripCard extends StatelessWidget {
  final TripModel trip;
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
                Icon(Icons.confirmation_num,
                    color: AppColors.greyColor, size: 22.sp),
                SizedBox(
                  width: 10.w,
                ),
                Text(
                  "رقم الرحلة:${trip.tripId}",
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
                  color: AppColors.greyColor,
                  size: 20.sp,
                ),
                SizedBox(
                  width: 10.w,
                ),
                Text(
                  "رقم الشاحنة : ${trip.truckNumber}",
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
              children: trip.subTrips!
                  .map((subTrip) => Row(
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
                          SizedBox(
                              width: 300.w,
                              child: TripCard(
                                subTrip: subTrip,
                              )),
                        ],
                      ))
                  .toList(),
            )
          ],
        ),
      ),
    );
  }
}