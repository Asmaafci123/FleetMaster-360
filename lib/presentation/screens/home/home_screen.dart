import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/data/models/trip_model/trip_model.dart';
import 'package:fms/logic/home/home_states.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/firebase/push_notification.dart';
import '../../../logic/home/home_cubit.dart';
import '../../widgets/custom_drawer.dart';
import 'Widgets/home_app_bar.dart';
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
  void initState() {
    super.initState();
    PushNotificationService.init(context);
    HomeCubit.get(context).getTrips();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        drawer: const CustomDrawer(),
        appBar: const CustomHomeAppBar(),
        body: BlocBuilder<HomeCubit, HomeStates>(
          builder: (context, state) {
            if (state is GetTripsLoading) {
              return Center(
                child: SizedBox(
                  child: Shimmer.fromColors(
                    baseColor: Colors.grey[300]!,
                    highlightColor: AppColors.primaryBlue.withOpacity(0.5),
                    child: Container(
                      height: 300.h,
                      margin: EdgeInsets.symmetric(horizontal: 16.w),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              );
            }
            if (state is GetTripsSuccess) {
              List<TripModel>? trips = [];
              trips = state.tripsResponseModel?.data.trips;
              log(AppConstants.installedTruck.toString());
              return Padding(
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
                        (trips != null && trips.isNotEmpty)
                            ? Expanded(
                                child: ListView.separated(
                                  separatorBuilder: (context, index) =>
                                      SizedBox(
                                    height: 5.h,
                                  ),
                                  //   padding: EdgeInsets.symmetric(vertical: 10.h,horizontal: 16.h),
                                  itemCount: trips.length,
                                  itemBuilder: (context, index) {
                                    return ParentTrip(trip: trips![index]);
                                  },
                                ),
                              )
                            : NoTrips()
                      ])));
            }
            if (state is GetTripsFail) {
              log(state.message ?? "errror");
              return SizedBox(
                height: 200.h,
                child: Center(
                  child: Text(
                    'حدث خطأ أثناء تحميل البيانات',
                      style: TextStyles.font20Regular(
                        context,
                      )
                  ),
                ),
              );
            }
            return Center(
              child: Text('لا توجد بيانات لعرضها',
                  style: TextStyles.font20Regular(
                    context,
                  )),
            );
          },
        ));
  }
}
