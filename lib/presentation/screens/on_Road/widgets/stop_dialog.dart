import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/logic/on_road/on_road_cubit.dart';
import 'package:fms/logic/on_road/on_road_state.dart';
import 'package:fms/presentation/screens/on_Road/widgets/stop_dialog_info.dart';

import '../../../../core/thems/app_colors.dart';
import '../../maintenance/widgets/time_unit.dart';

class StopDialog extends StatefulWidget {
  const StopDialog({super.key});

  @override
  State<StopDialog> createState() => _StopDialogState();
}

class _StopDialogState extends State<StopDialog> {
  Color hexToColor(String hex) {
    hex = hex.replaceAll('#', ''); // يشيل لو كان فيه # بدل 0x
    if (hex.startsWith('0x')) {
      hex = hex.substring(2);
    }
    return Color(int.parse('0xFF$hex'));
  }

  IconData? getIconFromName(String name) {
    const iconMap = {
      "block": Icons.block,
      "sunny": Icons.wb_sunny,
      "coffee": Icons.local_cafe,
      "warning": Icons.warning,
    };
    return iconMap[name];
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OnRoadCubit, OnRoadStates>(
      listener: (context, state) {
        if (state is SendStopStartTimeSuccess) {
          OnRoadCubit.get(context).startMaintenanceTimer();
          Navigator.of(context).pop();
          showGeneralDialog(
            context: context,
            barrierDismissible: false,
            barrierLabel: "",
            transitionDuration: Duration(milliseconds: 500),
            pageBuilder: (context, animation, secondaryAnimation) {
              return IntrinsicHeight(
                child: FadeTransition(
                  opacity: animation,
                  child: ScaleTransition(
                    scale: Tween<double>(begin: 0.8, end: 1.0).animate(
                      CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeOutBack,
                      ),
                    ),
                    child: BlocBuilder<OnRoadCubit, OnRoadStates>(
                      builder: (context, state) {
                        var cubit = OnRoadCubit.get(context);
                        return AlertDialog(
                          title: Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 10.h),
                              child: Text(
                               AppConstants.stopModel?.type=="Ban"? AppConstants.stopModel?.causeOfFailure??""  :"العطل قيد التنفيذ",
                                style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.mainColor,
                                  fontFamily: "Almarai",
                                ),
                              ),
                            ),
                          ),
                          content: SingleChildScrollView(
                            child: Column(
                              children: [
                                Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        TimeUnit(
                                          value:(cubit.elapsedTimeMaintenance.inSeconds)~/ 3600,
                                          unit: "ساعة",
                                          dividerFlag: true,
                                        ),
                                        SizedBox(width: 16.w),
                                        TimeUnit(
                                          value: (cubit.elapsedTimeMaintenance.inSeconds) ~/ 60,
                                          unit: "دقيقة",
                                          dividerFlag: true,
                                        ),
                                        SizedBox(width: 16.w),
                                        TimeUnit(
                                          value: (cubit.elapsedTimeMaintenance.inSeconds) % 60,
                                          unit: "ثانية",
                                          dividerFlag: false,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(height: 20.h),
                                Divider(
                                  indent: 40.w,
                                  endIndent: 40.w,
                                  color: AppColors.greyColor,
                                  thickness: 0.3,
                                ),
                                SizedBox(height: 20.h),
                                StopDialogInfo(
                                  title:AppConstants.stopModel?.type=="Ban"?"سبب التوقف": "📌 سبب العطل:",
                                  value: AppConstants.stopModel?.causeOfFailure??""
                                ),
                                StopDialogInfo(
                                  title: "🛠️ طريقة التعامل:",
                                  value: AppConstants.stopModel?.type=="Ban"?"":
                                  cubit.selectedWayToDealWithTruckBreakdowns?.name ?? "",
                                ),
                                StopDialogInfo(
                                  title: "📝 ملاحظات:",
                                  value: AppConstants.stopModel?.driverComment?? "لا توجد ملاحظات",
                                ),
                                SizedBox(height: 20.h),
                                ElevatedButton(
                                  onPressed: () {
                                    cubit.sendStopEndTime("Ban");
                                  },
                                  child: Text(
                                    AppConstants.stopModel?.type=="Ban"?"✅  إنهاء التوقف" :"✅  إنهاء الصيانة",
                                    style: TextStyle(fontFamily: "Almarai", fontSize: 14.sp),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green,
                                    foregroundColor: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          );
        }
      },
      builder: (context, state) {
        var cubit=OnRoadCubit.get(context);
        return AlertDialog(
          title: Center(
              child: Padding(
            padding: EdgeInsets.symmetric(vertical: 10.h),
            child: Text("اختر سبب التوقف",
                style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.mainColor,
                    fontFamily: "Almarai")),
          )),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ...OnRoadCubit.get(context)
                  .stopOptionsDynamic
                  .map((option) => ListTile(
                        leading: Icon(
                            getIconFromName(option.iconBath ?? "") ??
                                Icons.help_outline,
                            color: hexToColor(option.color ?? "")),
                        title: Text(option.label ?? "",
                            style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                                color: Colors.black,
                                fontFamily: "Almarai")),
                        trailing:
                            OnRoadCubit.get(context).selectedStopOption?.id ==
                                    option.id
                                ? Icon(Icons.check_circle, color: Colors.green)
                                : null,
                        onTap: () {
                          OnRoadCubit.get(context)
                              .changeSelectedStopOption(option);
                        },
                      )),
              SizedBox(height: 16.h),
              SizedBox(height: 10.h),
              IntrinsicWidth(
                child: ElevatedButton(
                  onPressed: () {
                    if (cubit.selectedStopOption!=null) {
                      cubit.sendStopStartTime("Ban");
                    }
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.build,
                        color: Colors.white,
                      ),
                      SizedBox(width: 5.w),
                      Text(
                        " بدء التوقف",
                        style: TextStyle(
                            fontFamily: "Almarai", fontSize: 14.sp),
                      ),
                    ],
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
