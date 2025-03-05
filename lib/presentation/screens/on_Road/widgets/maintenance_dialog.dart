import 'dart:async';
import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/thems/app_colors.dart';
import '../../../../logic/on_road/on_road_cubit.dart';
import '../../../../logic/on_road/on_road_state.dart';
import 'divider.dart';

class MaintenanceDialog extends StatelessWidget {

  final _formKey = GlobalKey<FormState>();
 final elapsedTime = 1000;
  int _remainingTime =30;
  MaintenanceDialog({super.key});
  Color getTimerColor() {
    if (elapsedTime < 300) return Colors.green; // أقل من 5 دقائق
    if (elapsedTime < 900) return Colors.orange; // أقل من 15 دقيقة
    return Colors.red; // أكثر من 15 دقيقة
  }
  String convertToArabicNumbers(int number) {
    final arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    return number.toString().split('').map((digit) {
      return arabicDigits[int.parse(digit)];
    }).join();
  }
  Widget _buildTimeUnit(int value, String unit, bool dividerFlag) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              convertToArabicNumbers(value).padLeft(2, '٠'),
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                fontFamily: "Almarai",
                color: AppColors.mainColor,
              ),
            ),
            dividerFlag ? SizedBox(width: 16.w) : SizedBox(),
            dividerFlag
                ? TripInfoDivider(
              color: AppColors.greyColor,
            )
                : SizedBox(),
          ],
        ),
        Text(
          unit,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.normal,
            fontFamily: "Almarai",
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OnRoadCubit, OnRoadStates>(
      listener: (context, state) {
        if (state is OnRoadBreakdownTimerUpdated) {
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
                      scale: Tween<double>(begin: 0.8, end: 1.0)
                          .animate(CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeOutBack,
                      )),
                      child: BlocConsumer<OnRoadCubit, OnRoadStates>(
                        listener: (context, state) {
                          if (state is OnRoadBreakdownEnded) {
                            Navigator.of(context).pop();
                          }
                        },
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
                                          _buildTimeUnit(_remainingTime ~/ 3600, "ساعة", true),
                                          SizedBox(width: 16.w),
                                          _buildTimeUnit((_remainingTime % 3600) ~/ 60, "دقيقة", true),
                                          SizedBox(width: 16.w),
                                          _buildTimeUnit(_remainingTime % 60, "ثانية", false),
                                        ],
                                      ),
                                      SizedBox(height: 20.h),
                                      CircularProgressIndicator(
                                        valueColor: AlwaysStoppedAnimation(getTimerColor()),
                                        strokeWidth: 8,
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
                                  _infoRow("📌 سبب العطل:", cubit.selectedReason),
                                  _infoRow("🛠️ طريقة التعامل:",
                                      cubit.selectedSolution),
                                  _infoRow(
                                      "📝 ملاحظات:",
                                      cubit.maintenanceNoteController.text
                                          .isNotEmpty
                                          ? cubit.maintenanceNoteController.text
                                          : "لا توجد ملاحظات"),
                                  SizedBox(height: 20.h),
                                  ElevatedButton(
                                    onPressed: () => cubit.endBreakdown(),
                                    child: Text("✅  إنهاء الصيانة",
                                        style: TextStyle(
                                            fontFamily: "Almarai",
                                            fontSize: 14.sp)),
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
              });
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
                      labelText: "سبب العطل",
                      labelStyle:
                          TextStyle(fontFamily: "Almarai", fontSize: 12.sp),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    items: cubit.breakdownReasons.map((reason) {
                      return DropdownMenuItem(
                        value: reason,
                        child: Text(reason),
                      );
                    }).toList(),
                    onChanged: (value) {
                      cubit.setBreakdownReason(value!);
                    },
                    validator: (value) { // ✅ التحقق من صحة الإدخال
                      if (value == null || value.isEmpty) {
                        return "يجب إدخال سبب العطل";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10.h),
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: "طريقة التعامل",
                      labelStyle:
                          TextStyle(fontFamily: "Almarai", fontSize: 12.sp),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    items: cubit.breakdownSolutions.map((solution) {
                      return DropdownMenuItem(
                        value: solution,
                        child: Text(solution),
                      );
                    }).toList(),
                    onChanged: (value) {
                      cubit.setBreakdownSolution(value!);
                    },
                    validator: (value) { // ✅ التحقق من صحة الإدخال
                      if (value == null || value.isEmpty) {
                        return "يجب إدخال التعامل مع العطل";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10.h),
                  TextFormField(
                    controller: cubit.maintenanceNoteController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      labelText: "ملاحظات إضافية",
                      labelStyle: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.mainColor,
                          fontFamily: "Almarai"),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide(
                            color: AppColors.mainColor, width: 1.5.w),
                      ),
                      prefixIcon: Icon(
                        Icons.note_alt,
                        color: AppColors.greyColor,
                      ),
                    ),
                    maxLines: 3,
                  ),
                  SizedBox(height: 10.h),
                  IntrinsicWidth(
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          cubit.startBreakdown();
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

  Widget _infoRow(String title, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14.sp,
              fontFamily: "Almarai",
            ),
          ),
          SizedBox(width: 5.w),
          Expanded(
            child: Text(
              value,
              style: TextStyle(fontSize: 14.sp, fontFamily: "Almarai"),
            ),
          ),
        ],
      ),
    );
  }
}
