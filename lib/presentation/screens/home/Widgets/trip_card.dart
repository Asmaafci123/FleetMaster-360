import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/data/models/sub_trip/sub_trip.dart';
import 'package:fms/logic/home/home_cubit.dart';
import 'package:fms/presentation/screens/home/Widgets/quantity_info.dart';
import 'package:fms/presentation/screens/home/Widgets/status_info.dart';
import 'package:fms/presentation/screens/selected_sub_trip/sub_trip_details_screen.dart';
import '../../../../core/thems/app_colors.dart';
import 'address_and_date_info.dart';
import 'from_to_icon.dart';
import 'material_info.dart';

class TripCard extends StatelessWidget {
  final SubTripModel subTrip;
  const TripCard({super.key, required this.subTrip});
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(10.w, 16.h, 10.w, 16.h),
        child: Column(
          children: [
            Row(
              children: [
                MaterialInfo(
                  material: subTrip.material ?? "-------",
                ),
                SizedBox(
                  width: 5.w,
                ),
                QuantityInfo(
                  quantity: "${subTrip.quantity.toString() ?? "-------"} طن",
                ),
                const Spacer(),
                StatusInfo(
                  subTripStatus: subTrip.status.toString(),
                )
              ],
            ),
            SizedBox(
              height: 16.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AddressAndDateInfo(
                  date: subTrip.fromDate.toString() ?? "-------",
                  address: subTrip.fromAddress ?? "-------",
                ),
                SizedBox(width: 5.w),
                const FromToTruckIcon(),
                SizedBox(width: 5.w),
                AddressAndDateInfo(
                  date: subTrip.toDate.toString() ?? "-------",
                  address: subTrip.toAddress ?? "-------",
                ),
              ],
            ),
            SizedBox(height: 20.h),
            ElevatedButton(
              onPressed: subTrip.start != 1
                  ? null
                  : () async {
               await Navigator.pushNamed(
                  context,
                  TripDetailsPage.routeName,
                  arguments: int.parse(subTrip.tripId ?? "0"),
                );
              },
              // onPressed: () {
              //   FirebaseCrashlytics.instance.crash(); // يعمل crash
              // },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                padding: EdgeInsets.symmetric(vertical: 10.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
              child: Center(
                child: Text(
                  subTrip.start != 2
                      ? (subTrip.status == AppStrings.pendingStatus.tr()
                          ? "ابدأ الرحلة"
                          : "تابع تنفيذ الرحلة")
                      : "الرحلة مكتملة",
                  style: TextStyles.font20Medium(
                    context,
                  ).copyWith(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
