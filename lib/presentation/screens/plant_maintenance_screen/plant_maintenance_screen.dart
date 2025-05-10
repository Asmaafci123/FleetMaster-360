import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/logic/maintenance_plant/maintenance_plant_cubit.dart';
import 'package:fms/logic/maintenance_plant/maintenance_plant_states.dart';
import 'package:fms/presentation/screens/home/home_screen.dart';
import 'package:fms/presentation/screens/notification/notification_screen.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_strings.dart';
import '../../../data/models/truck_model/truck_model.dart';
import '../../../injection_container.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_drawer.dart';
import '../maintenance/widgets/time_widget.dart';

class PlantMaintenanceScreen extends StatefulWidget {
  static const routeName = 'PlantMaintenanceScreen';
  const PlantMaintenanceScreen({super.key});

  @override
  State<PlantMaintenanceScreen> createState() => _PlantMaintenanceScreenState();
}

class _PlantMaintenanceScreenState extends State<PlantMaintenanceScreen> {
  bool inMaintenance = true;
  late Timer _timer;
  int _seconds = 0;
  @override
  void initState() {
    super.initState();
    if (AppConstants.maintenanceStartDateTime != null) {
      loadStartTime();
    }
    else {
      Future.microtask(() {
        sl<MaintenancePlantCubit>().sendMaintenanceStartTime();
      });
    }
  }

  void startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (inMaintenance && AppConstants.maintenanceStartDateTime != null) {
        final now = DateTime.now();
        final difference =
            now.difference(AppConstants.maintenanceStartDateTime!).inSeconds;
        setState(() {
          _seconds = difference < 0 ? 0 : difference;
        });
      } else {
        timer.cancel();
      }
    });
  }

  void loadStartTime() async {
    if (AppConstants.maintenanceStartDateTime != null) {
      final now = DateTime.now();
      final difference =
          now.difference(AppConstants.maintenanceStartDateTime!).inSeconds;
      setState(() {
        _seconds = difference;
      });
    }
    startTimer();
  }

  void stopTimer() {
    _timer.cancel();
  }

  @override
  void dispose() {
    stopTimer();
    super.dispose();
  }

  final elapsedTime = 1000;
  Color getTimerColor() {
    if (elapsedTime < 300) return Colors.green; // أقل من 5 دقائق
    if (elapsedTime < 900) return Colors.orange; // أقل من 15 دقيقة
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MaintenancePlantCubit>(),
      child: BlocConsumer<MaintenancePlantCubit, MaintenancePlantStates>(
        listener: (context, state) {
          if(state is SendMaintenancePlantStartTimeLoading)
            {
              loadingAlertDialog(context);
            }
          if(state is SendMaintenancePlantStartTimeSuccess)
            {
             // loadStartTime();
            }
          if(state is SendMaintenancePlantStartTimeFail)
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
          if(state is SendMaintenancePlantEndTimeLoading)
          {
            loadingAlertDialog(context);
          }
          if(state is SendMaintenancePlantEndTimeSuccess)
          {
            Navigator.of(context).pushNamedAndRemoveUntil(TripsScreen.routeName, (Route<dynamic> route) => false);
          }
          if(state is SendMaintenancePlantEndTimeFail)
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
         // var cubit=MaintenancePlantCubit.get(context);
          return Scaffold(
            backgroundColor: Colors.white,
            drawer: CustomDrawer(),
            appBar: CustomAppBar(
                title: "حالة الشاحنة",
                onMenuPressed: () {},
                onNotificationPressed: () {
                  Navigator.of(context)
                      .pushReplacementNamed(NotificationScreen.routeName);
                }),
            body: Column(
              children: [
                SizedBox(height: 10.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    children: [
                      Icon(
                        Icons.handyman,
                        color: AppColors.mainColor,
                        size: 20.sp,
                      ),
                      SizedBox(width: 5.w),
                      Text(
                        "الصيانه الدوريه تضمن سلامتك وسلامة الشاحنة",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: "Almarai",
                          color: AppColors.mainColor,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20.h),
                TimeWidget(
                  seconds: _seconds,
                ),
                SizedBox(height: 40.h),
                Image.asset("assets/images/maintenence_truck.jpg"),
                Spacer(),
                ElevatedButton(
                  onPressed: () {
                    MaintenancePlantCubit.get(context).sendMaintenanceEndTime();
                  },
                  child: Text(
                    "تحديث البيانات",
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontFamily: "Almarai",
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.mainColor,
                    elevation: 6, // 🔷 هنا تم إضافة الارتفاع
                    padding:
                        EdgeInsets.symmetric(horizontal: 40.w, vertical: 12.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
              ],
            ),
          );
        },
      ),
    );
  }
}
