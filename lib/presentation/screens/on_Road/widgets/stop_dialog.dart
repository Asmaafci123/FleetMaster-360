import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/logic/on_road/on_road_cubit.dart';
import 'package:fms/logic/on_road/on_road_state.dart';

import '../../../../core/thems/app_colors.dart';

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
      // زوّد اللي انت عايزه هنا
    };
    return iconMap[name];
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OnRoadCubit, OnRoadStates>(
      listener: (context, state) {
        if (state is ChangeSelectedStopOptionSuccess) {
          Navigator.pop(context);
          OnRoadCubit.get(context).startStopTimer();
          showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) {
                final cubit = OnRoadCubit.get(context);
                return BlocBuilder<OnRoadCubit, OnRoadStates>(
                  builder: (context, state) {
                    return AlertDialog(
                      title: Center(
                          child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: Text(cubit.selectedStopOption?.label ?? "",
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
                          Text(
                              "الوقت المنقضي: ${cubit.elapsedTime.inMinutes.toString().padLeft(2, '0')}:${(cubit.elapsedTime.inSeconds % 60).toString().padLeft(2, '0')}",
                              style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.redColor,
                                  fontFamily: "Almarai")),
                          SizedBox(height: 16.h),
                          ElevatedButton(
                            onPressed: cubit.selectedStopOption == null
                                ? () {}
                                : () {
                                    cubit.stopTimer();
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  AppColors.mainColor, // تغيير لون الخلفية
                            ),
                            child: Text("إنهاء التوقف",
                                style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                    fontFamily: "Almarai")),
                          ),
                          SizedBox(height: 16.h),
                        ],
                      ),
                    );
                  },
                );
              });
        }
      },
      builder: (context, state) {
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
            ],
          ),
        );
      },
    );
  }
}
