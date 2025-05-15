import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/data/models/sub_trip/sub_trip.dart';
import 'package:fms/presentation/screens/selected_sub_trip/widgets/trip_info_item.dart';

import '../../../../core/thems/app_colors.dart';
import '../../on_Road/widgets/divider.dart';
class TripInfoWidget extends StatelessWidget {
  final SubTripModel subTripModel;
  const TripInfoWidget({super.key,required this.subTripModel});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.w,vertical: 5.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 80,
            decoration: BoxDecoration(
                color: AppColors.mainColor,
                borderRadius: BorderRadius.circular(10.r)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TripInfoItem(
                  title: "الرحلة",
                  value: subTripModel.tripId??"",
                ),
                SizedBox(
                  width: 12.w,
                ),
                TripInfoDivider(
                  //  color: AppColors.greyColor,
                  color: Colors.white,
                ),
                SizedBox(
                  width: 12.w,
                ),
                TripInfoItem(
                  title: "الحالة",
                  value: subTripModel.status??"",
                ),
                SizedBox(
                  width: 12.w,
                ),
                TripInfoDivider(
                  //  color: AppColors.greyColor,
                  color: Colors.white,
                ),
                SizedBox(
                  width: 12.w,
                ),
                TripInfoItem(
                  title: "الحمولة",
                  value:subTripModel.material??"",
                ),
                SizedBox(
                  width: 12.w,
                ),
                TripInfoDivider(
                  //  color: AppColors.greyColor,
                  color: Colors.white,
                ),
                SizedBox(
                  width: 12.w,
                ),
                TripInfoItem(
                  title: "الكمية",
                  value: "${subTripModel.quantity??""} طن ",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
