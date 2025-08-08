import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/presentation/screens/home/Widgets/parent_tip_info.dart';
import 'package:fms/presentation/screens/home/Widgets/trip_card.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/thems/app_colors.dart';
import '../../../../data/models/trip_model/trip_model.dart';
class ParentTrip extends StatelessWidget {
  final TripModel trip;
  const ParentTrip({super.key,required this.trip});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 10.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
      elevation: 5,
      // color: Colors.white,
      color:AppColors.lightGrey,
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
                ParentTipInfo(info: "رقم الرحلة : ${trip.tripId}",),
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
                ParentTipInfo(info: "رقم الشاحنة : ${trip.truckNumber}",),
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            const Divider(
              thickness: 1,
              color: AppColors.darkGray,
            ),
            SizedBox(
              height: 10.h,
            ),
            Column(
              children: trip.subTrips!
                  .map((subTrip) => IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      children: [
                        CircleAvatar(
                          radius: 6.r,
                          backgroundColor: AppColors.primaryColor,
                        ),
                        Expanded(
                          child: Container(
                            width: 2.w,
                            color:  AppColors.primaryColor,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 300.w,
                      child: TripCard(
                        subTrip: subTrip,
                      ),
                    ),
                  ],
                ),
              ))
                  .toList(),
            )
          ],
        ),
      ),
    );
  }
}
