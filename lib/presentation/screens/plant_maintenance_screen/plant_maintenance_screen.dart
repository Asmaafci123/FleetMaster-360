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
import '../../../injection_container.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../helper.dart';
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
  @override
  void initState() {
    super.initState();
    MaintenancePlantCubit.get(context).initMaintenance();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MaintenancePlantCubit, MaintenancePlantStates>(
      listener: (context, state) {
        if (state is SendMaintenancePlantStartTimeLoading) {
          loadingAlertDialog(context);
        }
        if (state is MaintenancePlantTimerStarted) {}
        if (state is MaintenancePlantTimerUpdated) {}
        if (state is SendMaintenancePlantStartTimeSuccess) {
          // loadStartTime();
        }
        if (state is SendMaintenancePlantStartTimeFail) {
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
        if (state is SendMaintenancePlantEndTimeLoading) {
          loadingAlertDialog(context);
        }
        if (state is SendMaintenancePlantEndTimeSuccess) {
          Navigator.pop(context);
          if (state.maintenanceFeedback == AppStrings.inMaintenance.tr()) {
            showMessageDialog(
              context: context,
              isSucceeded: true,
              message: state.maintenanceFeedback,
            );
          } else if (state.maintenanceFeedback ==
              AppStrings.maintenanceCompleted.tr()) {
            showMessageDialog(
                context: context,
                isSucceeded: true,
                message: state.maintenanceFeedback,
                onPressedOk: () => Navigator.of(context)
                    .pushNamedAndRemoveUntil(TripsScreen.routeName,
                        (Route<dynamic> route) => false));
          }
        }
        if (state is SendMaintenancePlantEndTimeFail) {
          Navigator.pop(context);
          if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
            showMessageDialog(
                context: context,
                isSucceeded: false,
                message: state.message,
                onPressedOk: () {
                  logOutFuelMaintenance(context,false,shouldShowDialog: true);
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
        int seconds = 0;
        if (state is MaintenancePlantTimerStarted) {
          seconds = state.seconds ?? 0;
        } else if (state is MaintenancePlantTimerUpdated) {
          seconds = state.seconds ?? 0;
        }
        return Scaffold(
          backgroundColor: Colors.white,
          drawer: const CustomDrawer(
            isAdmin: false,
          ),
          appBar: CustomAppBar(
              title: "حالة الشاحنة",
              onMenuPressed: () {
                Scaffold.of(context).openDrawer();
              },
              onNotificationPressed: () {
                Navigator.of(context).pushNamed(NotificationScreen.routeName);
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
                    Flexible(
                      child: Text(
                        "الصيانه الدوريه تضمن سلامتك وسلامة الشاحنة",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          fontFamily: "Almarai",
                          color: AppColors.mainColor,
                        ),
                        maxLines: 2,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              TimeWidget(
                seconds: seconds,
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
    );
  }
}
