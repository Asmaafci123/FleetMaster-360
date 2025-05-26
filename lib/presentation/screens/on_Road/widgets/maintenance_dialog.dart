
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/data/models/cause_of_truck_failure/cause_of_truck_failure.dart';
import 'package:fms/data/models/way_to_deal_with_truck_breakdowns/way_to_deal_with_truck_breakdowns.dart';
import 'package:fms/presentation/screens/on_Road/widgets/stop_dialog_info.dart';
import '../../../../core/thems/app_colors.dart';
import '../../../../logic/on_road/on_road_cubit.dart';
import '../../../../logic/on_road/on_road_state.dart';
import '../../../widgets/custom_text_field.dart';
import '../../maintenance/widgets/time_unit.dart';

class MaintenanceDialog extends StatefulWidget {

  MaintenanceDialog({super.key});

  @override
  State<MaintenanceDialog> createState() => _MaintenanceDialogState();
}

class _MaintenanceDialogState extends State<MaintenanceDialog> {
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
  }


  @override
  void dispose() {
    super.dispose();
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
            final cubit = OnRoadCubit.get(context);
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
                              "العطل قيد التنفيذ",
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
                                  SizedBox(height: 20.h),
                                  // CircularProgressIndicator(
                                  //   valueColor: AlwaysStoppedAnimation(getTimerColor(elapsedTime)),
                                  //   strokeWidth: 8,
                                  // ),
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
                                title: "👷 المسؤول عن الصيانة:",
                                value:AppConstants.stopModel?.responsibleOption??"",
                              ),
                              StopDialogInfo(
                                title: "📌 سبب العطل:",
                                value: AppConstants.stopModel?.causeOfFailure?? "",
                              ),
                              StopDialogInfo(
                                title: "🛠️ طريقة التعامل:",
                                value: AppConstants.stopModel?.wayOfDeal?? "",
                              ),
                              StopDialogInfo(
                                title: "📝 ملاحظات:",
                                value: AppConstants.stopModel?.driverComment?? "لا توجد ملاحظات",
                              ),
                              SizedBox(height: 20.h),
                              ElevatedButton(
                                onPressed: () {
                                  cubit.sendStopEndTime("Maintenance");
                                },
                                child: Text(
                                  "✅  إنهاء الصيانة",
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
        var cubit = OnRoadCubit.get(context);
        return AlertDialog(
          title: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 10.h),
              child: Text(
                "إبلاغ عن عطل الشاحنة",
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
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: 'المسؤول عن الصيانة',
                      labelStyle:
                      TextStyle(fontFamily: "Almarai", fontSize: 12.sp),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    items: cubit.responsibleOptions.map((item) {
                      return DropdownMenuItem(
                        value: item,
                        child: Text( item?? "",
                        style:  TextStyle(fontFamily: "Almarai", fontSize: 12.sp),),
                      );
                    }).toList(),
                    onChanged: (value) {
                     cubit.changeSelectedResponsibleOptions(value);
                    },
                    validator: (value) {
                      if (value == null) {
                        return "يجب إدخال المسؤول عن الصيانة";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10.h),
                  DropdownButtonFormField<CauseOfTruckFailureModel>(
                    decoration: InputDecoration(
                      labelText: cubit.selectedResponsible== 'قسم الصيانة'?'قسم الصيانة':"سبب العطل",
                      labelStyle:
                          TextStyle(fontFamily: "Almarai", fontSize: 12.sp),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    items: cubit.causesOfTruckFailure.map((reason) {
                      return DropdownMenuItem(
                        value: reason,
                        child: Text(reason.name ?? ""),
                      );
                    }).toList(),
                    onChanged:cubit.selectedResponsible== 'قسم الصيانة'?null: (value) {
                      cubit.changeSelectedCauseOfTruckFailure(value!);
                    },
                    validator: (value) {
                      // ✅ التحقق من صحة الإدخال
                      if (value == null) {
                        return "يجب إدخال سبب العطل";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10.h),
                  DropdownButtonFormField<WayToDealWithTruckBreakdownsModel>(
                    decoration: InputDecoration(
                      labelText:  cubit.selectedResponsible== 'قسم الصيانة'?'قسم الصيانة':"طريقة التعامل",
                      labelStyle:
                          TextStyle(fontFamily: "Almarai", fontSize: 12.sp),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    items: cubit.waysToDealWithTruckBreakdowns.map((solution) {
                      return DropdownMenuItem(
                        value: solution,
                        child: Text(solution.name ?? ""),
                      );
                    }).toList(),
                    onChanged:cubit.selectedResponsible== 'قسم الصيانة'?null: (value) {
                      cubit.changeSelectedWayToDealWithTruckBreakdowns(value!);
                    },
                    validator: (value) {
                      if (value == null) {
                        return "يجب إدخال التعامل مع العطل";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10.h),
                  MyTextFormField(
                    controller: cubit.maintenanceNoteController,
                    label: "ملاحظات إضافية",
                    prefixIcon: Icons.note_alt,
                    keyboardType: TextInputType.text,
                    maxLines: 3,
                  ),
                  SizedBox(height: 10.h),
                  IntrinsicWidth(
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          cubit.sendStopStartTime("Maintenance");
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
                            " بدء الصيانة",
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
            ),
          ),
        );
      },
    );
  }
}
