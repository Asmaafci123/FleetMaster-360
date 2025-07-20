import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_cubit.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_states.dart';
import 'package:fms/logic/on_road/on_road_cubit.dart';
import 'package:fms/logic/on_road/on_road_state.dart';
import 'package:fms/presentation/listeners/conver_trip_listener.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import 'package:geolocator/geolocator.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/thems/app_colors.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../helper.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_drawer.dart';
import '../notification/notification_screen.dart';
import '../splsh/splash-screen.dart';

class WaitingPlantScreen extends StatefulWidget {
  static const routeName = 'WaitingPlantScreen';

  const WaitingPlantScreen({super.key});

  @override
  State<WaitingPlantScreen> createState() => _WaitingPlantScreenState();
}

class _WaitingPlantScreenState extends State<WaitingPlantScreen> {
  Timer? _distanceTimer;
  bool _calledOnce = false;

  @override
  void initState() {
    super.initState();
    //ابدأ التحقق دوريًا بعد أول إطار
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startPeriodicDistanceCheck();
    });
  }

  void _startPeriodicDistanceCheck() {
    // تحقق فورًا ثم كل 5 ثوانٍ
    _checkDistanceAndNavigate();
    _distanceTimer = Timer.periodic(Duration(seconds: 5), (_) {
      _checkDistanceAndNavigate();
    });
  }

  Future<void> _checkDistanceAndNavigate() async {
    try {
      LocationPermission perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
        if (perm == LocationPermission.denied) return;
      }

      Position current = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      const double targetLat = 27.167842067825994;
      const double targetLng = 31.017886098443032;

      double distance = Geolocator.distanceBetween(
        current.latitude,
        current.longitude,
        targetLat,
        targetLng,
      );

      if (distance >= 3000) {
        _distanceTimer?.cancel();
        if (mounted) {
          Navigator.pushReplacementNamed(context, SplashWidget.routeName);
        }
      }
    } catch (e) {
      debugPrint('Error checking distance: $e');
    }
  }

  @override
  void dispose() {
    _distanceTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ConfirmConvertTripCubit, ConfirmConvertTripStates>(
      listener: confirmConvertTripListener,
      builder: (context, state) {
        return BlocConsumer<OnRoadCubit, OnRoadStates>(
          listener: (context, state) {
            // TODO: implement listener

            if (state is LeavePlantLoading) {
              loadingAlertDialog(context);
            }
            if (state is LeavePlantFail) {
              Navigator.pop(context);
              if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
                showMessageDialog(
                    context: context,
                    isSucceeded: false,
                    message: state.message,
                    onPressedOk: () {
                      logOut(context, false);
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
            if (state is LeavePlantSuccess) {
              Navigator.pop(context);
              final isConverted = state.isConverted;
              // bool isConverted = true;
              if (isConverted == true && !_calledOnce) {
                _calledOnce = true;
                ConfirmConvertTripCubit.get(context).confirmConvertTrip();
              } else {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  SplashWidget.routeName,
                  (Route<dynamic> route) => false,
                );
              }
            }
          },
          builder: (context, state) {
            return Scaffold(
              drawer: const CustomDrawer(
                isAdmin: false,
              ),
              appBar: PreferredSize(
                preferredSize: Size.fromHeight(kToolbarHeight),
                child: Builder(
                  builder: (context) => CustomAppBar(
                      title: 'بدء الرحلة',
                      onMenuPressed: () {
                        Scaffold.of(context).openDrawer();
                      },
                      onNotificationPressed: () {
                        Navigator.of(context)
                            .pushNamed(NotificationScreen.routeName);
                      }),
                ),
              ),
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
                    'اضغط ابدأ الرحلة حينما تكون جاهز للتحرك...',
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
                      padding: EdgeInsets.symmetric(
                          horizontal: 40.w, vertical: 10.h),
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
      },
    );
  }
}
