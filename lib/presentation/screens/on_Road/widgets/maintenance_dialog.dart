import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/thems/app_colors.dart';
import '../../../../logic/on_road/on_road_cubit.dart';
import '../../../../logic/on_road/on_road_state.dart';

class MaintenanceDialog extends StatelessWidget {
  const MaintenanceDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OnRoadCubit, OnRoadStates>(
      listener: (context, state) {},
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
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: "سبب العطل",
                    labelStyle: TextStyle(fontFamily: "Almarai", fontSize: 12.sp),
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
                ),
                SizedBox(height: 10.h),
                DropdownButtonFormField<String>(
                  decoration: InputDecoration(
                    labelText: "طريقة التعامل",
                    labelStyle: TextStyle(fontFamily: "Almarai", fontSize: 12.sp),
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
                ),
                SizedBox(height: 10.h),
                TextField(
                  maxLines: 3,
                  decoration: InputDecoration(
                    labelText: "ملاحظات إضافية",
                    labelStyle: TextStyle(fontFamily: "Almarai", fontSize: 12.sp),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                ),
                SizedBox(height: 10.h),

                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () => cubit.startBreakdown(),
                      child: Text("📌 بدء العطل",style: TextStyle(
                          fontFamily: "Almarai",
                          fontSize: 12.sp
                      ),),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                      ),
                    ),
                   // SizedBox(height: 10.h),
                    Spacer(),
                    ElevatedButton(
                      onPressed: () => cubit.endBreakdown(),
                      child: Text("✅ إنهاء العطل",style: TextStyle(
                          fontFamily: "Almarai",
                          fontSize: 12.sp
                      )),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                    ),

                  ],
                ),
                SizedBox(height: 10.h),
                Text(
                  "⏳ المدة: ${cubit.breakdownDuration}",
                  style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold,fontFamily: "Almarai",),
                ),
              ],
            ),
          ),

        );
      },
    );
  }
}
