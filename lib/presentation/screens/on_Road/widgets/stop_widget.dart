import 'dart:async';
import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_cubit.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_states.dart';
import 'package:fms/logic/on_road/on_road_cubit.dart';
import 'package:fms/logic/on_road/on_road_state.dart';
import 'package:fms/presentation/listeners/conver_trip_listener.dart';
import 'package:fms/presentation/screens/on_Road/widgets/stop_dialog_info.dart';
import 'package:fms/presentation/screens/on_Road/widgets/trip_info.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/thems/app_colors.dart';
import '../../../../data/models/stop_option_model/stop_option_model.dart';
import '../../../../utilis/dialogs/message_dialog.dart';
import '../../../helper.dart';
import '../../maintenance/widgets/time_unit.dart';

class StopWidget extends StatefulWidget {
  const StopWidget({super.key});

  @override
  State<StopWidget> createState() => _StopWidgetState();
}

class _StopWidgetState extends State<StopWidget> {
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

  late FlutterTts flutterTts;
  bool _calledOnce = false;
  bind() async {
    context.read<OnRoadCubit>().getStopOptions();
  }
  @override
  void initState() {
    flutterTts = FlutterTts();
   if(AppConstants.stopModel==null) bind();
    super.initState();
  }

  Future<void> _speakWarningMessage() async {
    await flutterTts.setLanguage("ar");
    await flutterTts.setSpeechRate(0.5); // سرعة القراءة
    await flutterTts.speak(
      "الرجاء عزل السيارة أثناء التوقف ووضع اثنين صدادة تحت الكوتش. الرجاء إطفاء المحرك لتجنب استهلاك الوقود.",
    );
  }



  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ConfirmConvertTripCubit, ConfirmConvertTripStates>(
      listener: confirmConvertTripListener,
      builder: (context, state) {
        return BlocConsumer<OnRoadCubit, OnRoadStates>(
          listener: (context, state) async {
            if (state is GetStopOptionsLoading) {
              loadingAlertDialog(context);
            }
            if (state is GetStopOptionsSuccess) {
             final isConverted = state.getStopOptionsResponseModel?.data?.isConverted;
          //    bool isConverted = true;
              if (isConverted == true && !_calledOnce) {
               // Navigator.of(context).pop();
                _calledOnce = true;
                ConfirmConvertTripCubit.get(context).confirmConvertTrip();
              } else {
                OnRoadCubit.get(context).changeBodyIndex(3);
              }
            }
            if (state is GetStopOptionsFail) {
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
            if (state is ChangeSelectedStopOptionSuccess) {}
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
              final isConverted = state.sendStartTimeResponse?.data?.isConverted;
            //  bool isConverted =true;
              if (isConverted == true && !_calledOnce) {
                _calledOnce = true;
                ConfirmConvertTripCubit.get(context).confirmConvertTrip();
              } else {
                OnRoadCubit.get(context).startMaintenanceTimer();
                OnRoadCubit.get(context).toggleStopBar(true);
                _speakWarningMessage();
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
              Navigator.pop(context);
          //    final isConverted =state.sendStopEndTimeResponse?.data?.isConverted;
              bool isConverted =true;
              if (isConverted == true && !_calledOnce) {
                _calledOnce = true;
                await ConfirmConvertTripCubit.get(context).confirmConvertTrip();
              } else {
                OnRoadCubit.get(context).toggleStopBar(false);
                showMessageDialog(
                  context: context,
                  isSucceeded: true,
                  message: "تم التسجيل بنجاح",
                  onPressedOk: () =>
                      OnRoadCubit.get(context).changeBodyIndex(2),
                );
              }
            }
          },
          builder: (context, state) {
            var cubit = OnRoadCubit.get(context);
            return Column(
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
                        Center(
                          child: Text(
                            "الرجاء عزل السيارة اثناء التوقف ووضع 2 صداده تحت الكوتش \n الرجاء اطفاء المحرك لتجنب استهلاك الوقود",
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.redColor,
                              fontFamily: "Almarai",
                            ),
                            textAlign: TextAlign.center,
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
                        if (AppConstants.stopModel?.type != "Ban") ...[
                          StopDialogInfo(
                            title: "🛠️ طريقة التعامل:",
                            value: AppConstants.stopModel?.wayOfDeal ?? "",
                          ),
                        ],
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
                                  cubit.sendStopEndTime("Ban");
                                },
                                child: Text(
                                    AppConstants.stopModel?.type == "Ban"
                                        ? " إنهاء التوقف"
                                        : " إنهاء الصيانة",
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
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text("اختر سبب التوقف",
                            style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w800,
                                color: AppColors.mainColor,
                                fontFamily: "Almarai")),
                        SizedBox(height: 16.h),
                        DropdownButtonFormField<StopOptionModel>(
                          value: OnRoadCubit.get(context).selectedStopOption,
                          items: OnRoadCubit.get(context)
                              .stopOptionsDynamic
                              .map((option) {
                            return DropdownMenuItem<StopOptionModel>(
                              value: option,
                              child: Row(
                                children: [
                                  Icon(
                                    getIconFromName(option.iconBath ?? "") ??
                                        Icons.help_outline,
                                    color: hexToColor(option.color ?? ""),
                                  ),
                                  SizedBox(width: 10.w),
                                  Text(
                                    option.label ?? "",
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black,
                                      fontFamily: "Almarai",
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              OnRoadCubit.get(context)
                                  .changeSelectedStopOption(value);
                            }
                          },
                          isExpanded: true,
                          icon: Icon(Icons.arrow_drop_down),
                          decoration: InputDecoration(
                            labelText: "اختر سبب التوقف",
                            labelStyle: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey,
                              fontFamily: "Almarai",
                            ),
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 12.w, vertical: 14.h),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              borderSide: BorderSide(color: Colors.grey),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              borderSide:
                                  BorderSide(color: AppColors.mainColor),
                            ),
                          ),
                        ),
                        SizedBox(height: 16.h),
                        IntrinsicWidth(
                          child: ElevatedButton(
                            onPressed: () {
                              if (cubit.selectedStopOption != null) {
                                // showMessageDialog(
                                //   context: context,
                                //   isSucceeded: true,
                                //   message: "الرجاء عزل السيارة اثناء التوقف ووضع 2 صداده تحت الكوتش \n الرجاء اطفاء المحرك لتجنب استهلاك الوقود",
                                //   onPressedOk: () => cubit.sendStopStartTime("Ban")
                                // );
                                cubit.sendStopStartTime("Ban");
                              }
                            },
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8.w, vertical: 10.h),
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
                ]
              ],
            );
          },
        );
      },
    );
  }
}
