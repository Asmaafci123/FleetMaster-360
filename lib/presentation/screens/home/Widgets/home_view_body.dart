import 'dart:developer';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/data/models/trip_model/trip_model.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_cubit.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_states.dart';
import 'package:fms/logic/home/home_cubit.dart';
import 'package:fms/logic/home/home_states.dart';
import 'package:fms/presentation/helper.dart';
import 'package:fms/presentation/screens/home/Widgets/no_trips.dart';
import 'package:fms/presentation/screens/home/Widgets/parent_trip.dart';
import 'package:fms/presentation/screens/home/Widgets/welcom_driver.dart';
import 'package:fms/utilis/dialogs/message_dialog.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/firebase/push_notification.dart';
import '../../../listeners/conver_trip_listener.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  @override
  void initState() {
    super.initState();
    PushNotificationService.init(context);
    HomeCubit.get(context).getTrips();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ConfirmConvertTripCubit, ConfirmConvertTripStates>(
      listener: confirmConvertTripListener,
      builder: (context, state) {
        return BlocListener<HomeCubit, HomeStates>(
          listener: (context, state) {
            if(state is GetTripsFail)
              {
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
          child: BlocBuilder<HomeCubit, HomeStates>(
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
                // bool? isConverted=state.tripsResponseModel?.data.isConverted;
                // bool? isConverted=true;
                //  if (isConverted == true && !_calledOnce) {
                //    _calledOnce = true;
                //    ConfirmConvertTripCubit.get(context).confirmConvertTrip();
                //  }
                return Padding(
                    padding:
                    EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                    child: SizedBox.expand(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              WelComDriver(
                                driverName: AppConstants.userModel?.userName ??
                                    "",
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
              return Center(
                child: Text('لا توجد بيانات لعرضها',
                    style: TextStyles.font20Regular(
                      context,
                    )),
              );
            },
          ),
        );
      },
    );
  }
}
