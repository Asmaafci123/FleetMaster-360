import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_cubit.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_states.dart';
import 'package:fms/presentation/listeners/conver_trip_listener.dart';
import 'package:fms/presentation/screens/on_Road/widgets/stop_dialog_info.dart';
import 'package:fms/presentation/screens/on_Road/widgets/trip_info.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/thems/app_colors.dart';
import '../../../../data/models/cause_of_truck_failure/cause_of_truck_failure.dart';
import '../../../../data/models/way_to_deal_with_truck_breakdowns/way_to_deal_with_truck_breakdowns.dart';
import '../../../../logic/on_road/on_road_cubit.dart';
import '../../../../logic/on_road/on_road_state.dart';
import '../../../../utilis/dialogs/loading_dialog.dart';
import '../../../../utilis/dialogs/message_dialog.dart';
import '../../../helper.dart';
import '../../../widgets/custom_text_field.dart';
import '../../maintenance/widgets/time_unit.dart';
import '../../plant_maintenance_screen/plant_maintenance_screen.dart';

class FailureWidget extends StatefulWidget {
  const FailureWidget({super.key});

  @override
  State<FailureWidget> createState() => _FailureWidgetState();
}

class _FailureWidgetState extends State<FailureWidget> {
  final _formKey = GlobalKey<FormState>();
  bool _calledOnce = false;

  bind() async {
    context.read<OnRoadCubit>().getMaintenanceData();
  }
  @override
  void initState() {
    bind();
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    final cubit = OnRoadCubit.get(context);
    return BlocConsumer<ConfirmConvertTripCubit, ConfirmConvertTripStates>(
      listener: confirmConvertTripListener,
      builder: (context, state) {
        return BlocConsumer<OnRoadCubit, OnRoadStates>(
            listener: (context, state) {
          if (state is GetMaintenanceDataLoading) {
            loadingAlertDialog(context);
          }
          if (state is GetMaintenanceDataSuccess) {
           final isConverted =
               state.getMaintenanceDataResponse?.data.isConverted;
            // bool isConverted =true;
            if (isConverted == true && !_calledOnce) {
              _calledOnce = true;
              ConfirmConvertTripCubit.get(context).confirmConvertTrip();
            } else{
              OnRoadCubit.get(context).changeBodyIndex(1);
            }
          }
          if (state is GetMaintenanceDataFail) {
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
          if (state is SendStopStartTimeLoading) {
            loadingAlertDialog(context);
          }
          if (state is SendStopStartTimeFail) {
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
          if (state is SendStopStartTimeSuccess) {
            Navigator.pop(context);
            //final isConverted = state.sendStartTimeResponse?.data?.isConverted;
             bool isConverted =true;
            if (isConverted == true && !_calledOnce) {
              _calledOnce = true;
              ConfirmConvertTripCubit.get(context).confirmConvertTrip();
            } else {
              OnRoadCubit.get(context).startMaintenanceTimer();
              OnRoadCubit.get(context).toggleStopBar(true);
            }
          }
          if (state is UpdateMaintenanceTimerSuccess) {}
          if (state is ShowStopBarSuccess) {}
          if (state is SendStopEndTimeLoading) {
            loadingAlertDialog(context);
          }
          if (state is SendStopEndTimeFail) {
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
          if (state is SendStopEndTimeSuccess) {
            Navigator.of(context).pop();
            final isConverted =
                state.sendStopEndTimeResponse?.data?.isConverted;
            //  bool isConverted =true;
            if (isConverted == true && !_calledOnce) {
              _calledOnce = true;
              ConfirmConvertTripCubit.get(context).confirmConvertTrip();
            } else {
              String? maintenanceFeedback =
                  state.sendStopEndTimeResponse?.data?.maintenanceFeedback;
              if (maintenanceFeedback == AppStrings.inMaintenance.tr()) {
                showMessageDialog(
                  context: context,
                  isSucceeded: true,
                  message: maintenanceFeedback,
                );
              } else if (maintenanceFeedback ==
                  AppStrings.maintenanceCompleted.tr()) {
                showMessageDialog(
                  context: context,
                  isSucceeded: true,
                  message: maintenanceFeedback,
                  onPressedOk: () =>
                      OnRoadCubit.get(context).changeBodyIndex(2),
                );
              } else {
                showMessageDialog(
                  context: context,
                  isSucceeded: true,
                  message: maintenanceFeedback,
                  onPressedOk: () => Navigator.pushReplacementNamed(
                      context, PlantMaintenanceScreen.routeName),
                );
              }
            }
          }
        }, builder: (context, state) {
          return SingleChildScrollView(
            child: Column(
              children: [
                TripInfo(
                  distance: AppConstants.lastDistance ?? 0,
                ),
                if (cubit.showStopBar) ...[
                  Container(
                    width: double.infinity,
                    margin:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                    padding: EdgeInsets.all(16.r),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      border: Border.all(color: AppColors.mainColor),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Text(
                            AppConstants.stopModel?.type == "Ban"
                                ? AppConstants.stopModel?.causeOfFailure ?? ""
                                : "العطل قيد التنفيذ",
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.mainColor,
                              fontFamily: "Almarai",
                            ),
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TimeUnit(
                              value: cubit.elapsedTimeMaintenance.inSeconds ~/
                                  3600,
                              unit: "ساعة",
                              dividerFlag: true,
                            ),
                            SizedBox(width: 16.w),
                            TimeUnit(
                              value: (cubit.elapsedTimeMaintenance.inSeconds %
                                      3600) ~/
                                  60,
                              unit: "دقيقة",
                              dividerFlag: true,
                            ),
                            SizedBox(width: 16.w),
                            TimeUnit(
                              value:
                                  cubit.elapsedTimeMaintenance.inSeconds % 60,
                              unit: "ثانية",
                              dividerFlag: false,
                            ),
                          ],
                        ),
                        SizedBox(height: 10.h),
                        StopDialogInfo(
                          title: "👷 المسؤول عن الصيانة:",
                          value:
                              AppConstants.stopModel?.responsibleOption ?? "",
                        ),
                        StopDialogInfo(
                          title: "📌 سبب العطل:",
                          value: AppConstants.stopModel?.causeOfFailure ?? "",
                        ),
                        StopDialogInfo(
                          title: "🛠️ طريقة التعامل:",
                          value: AppConstants.stopModel?.wayOfDeal ?? "",
                        ),
                        StopDialogInfo(
                          title: "📝 ملاحظات:",
                          value: AppConstants.stopModel?.driverComment ??
                              "لا توجد ملاحظات",
                        ),
                        SizedBox(height: 10.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8.w, vertical: 10.h),
                              child: ElevatedButton(
                                onPressed: () {
                                  cubit.sendStopEndTime("Maintenance");
                                },
                                child: Text(
                                    AppConstants.stopModel?.type == "Ban"
                                        ? "✅ إنهاء التوقف"
                                        : "✅ إنهاء الصيانة",
                                    style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                        fontFamily: "Almarai")),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
                if (cubit.showStopBar == false) ...[
                  Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
                    child: Column(
                      children: [
                        Text(
                          "إبلاغ عن عطل الشاحنة",
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w800,
                            color: AppColors.mainColor,
                            fontFamily: "Almarai",
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Form(
                          key: _formKey,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              DropdownButtonFormField<String>(
                                decoration: InputDecoration(
                                  labelText: 'المسؤول عن الصيانة',
                                  labelStyle: TextStyle(
                                      fontFamily: "Almarai", fontSize: 12.sp),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                ),
                                items: cubit.responsibleOptions.map((item) {
                                  return DropdownMenuItem(
                                    value: item,
                                    child: Text(
                                      item ?? "",
                                      style: TextStyle(
                                          fontFamily: "Almarai",
                                          fontSize: 12.sp),
                                    ),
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
                              SizedBox(height: 16.h),
                              DropdownButtonFormField<CauseOfTruckFailureModel>(
                                decoration: InputDecoration(
                                  labelText:
                                      cubit.selectedResponsible == 'قسم الصيانة'
                                          ? 'قسم الصيانة'
                                          : "سبب العطل",
                                  labelStyle: TextStyle(
                                      fontFamily: "Almarai", fontSize: 12.sp),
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
                                onChanged: cubit.selectedResponsible ==
                                        'قسم الصيانة'
                                    ? null
                                    : (value) {
                                        cubit.changeSelectedCauseOfTruckFailure(
                                            value!);
                                      },
                                validator: (value) {
                                  // ✅ التحقق من صحة الإدخال
                                  if (value == null &&
                                      cubit.selectedResponsible !=
                                          'قسم الصيانة') {
                                    return "يجب إدخال سبب العطل";
                                  }
                                  return null;
                                },
                              ),
                              SizedBox(height: 16.h),
                              DropdownButtonFormField<
                                  WayToDealWithTruckBreakdownsModel>(
                                decoration: InputDecoration(
                                  labelText:
                                      cubit.selectedResponsible == 'قسم الصيانة'
                                          ? 'قسم الصيانة'
                                          : "طريقة التعامل",
                                  labelStyle: TextStyle(
                                      fontFamily: "Almarai", fontSize: 12.sp),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                ),
                                items: cubit.waysToDealWithTruckBreakdowns
                                    .map((solution) {
                                  return DropdownMenuItem(
                                    value: solution,
                                    child: Text(solution.name ?? ""),
                                  );
                                }).toList(),
                                onChanged:
                                    cubit.selectedResponsible == 'قسم الصيانة'
                                        ? null
                                        : (value) {
                                            cubit
                                                .changeSelectedWayToDealWithTruckBreakdowns(
                                                    value!);
                                          },
                                validator: (value) {
                                  if (value == null &&
                                      cubit.selectedResponsible !=
                                          'قسم الصيانة') {
                                    return "يجب إدخال التعامل مع العطل";
                                  }
                                  return null;
                                },
                              ),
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
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 8.w, vertical: 10.h),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.build,
                                          color: Colors.white,
                                        ),
                                        SizedBox(width: 5.w),
                                        Text(
                                          " بدء الصيانة",
                                          style: TextStyle(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.white,
                                              fontFamily: "Almarai"),
                                        ),
                                      ],
                                    ),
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
                      ],
                    ),
                  ),
                ]
              ],
            ),
          );
        });
      },
    );
  }
}
