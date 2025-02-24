import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/presentation/screens/take5/widgets/action_button.dart';
import 'package:fms/presentation/screens/take5/widgets/drop_down.dart';

import '../../../core/thems/app_colors.dart';
import '../../../injection_container.dart';
import '../../../logic/take5/take5_cubit.dart';
import '../../../logic/take5/take5_state.dart';

class RiskSelectionScreen extends StatefulWidget {
  static const routeName = 'RiskSelectionScreen';
  const RiskSelectionScreen({super.key});

  @override
  State<RiskSelectionScreen> createState() => _RiskSelectionScreenState();
}

class _RiskSelectionScreenState extends State<RiskSelectionScreen> {

  @override
  Widget build(BuildContext context) {
    return BlocProvider<Take5Cubit>(
      create: (context) => sl<Take5Cubit>(),
      child: BlocConsumer<Take5Cubit, Take5States>(
        listener: (context, state) {

        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              centerTitle: true,
              title: Text("المخاطر",
                  style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w800,
                      color: AppColors.mainColor,
                      fontFamily: "Almarai")),
              actions: [
                IconButton(
                  iconSize: 32.sp,
                  padding: EdgeInsets.all(12.sp),
                  icon: Icon(Icons.notifications_none_sharp,
                      color: AppColors.mainColor),
                  onPressed: () {
                    // فتح الإعدادات
                  },
                ),
              ],
              leading: IconButton(
                iconSize: 28.sp,
                padding: EdgeInsets.all(12.sp),
                icon: Icon(Icons.menu),
                onPressed: () {
                  // Open drawer
                },
              ),
            ),
            body: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.warning, color: Colors.orange, size: 30.sp),
                      SizedBox(width: 8.w),
                      Text(
                        'حدد المخاطر التي قد تواجهها أثناء العمل',
                        style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w800,
                            color: AppColors.mainColor,
                            fontFamily: "Almarai"),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    'نوع الخطر',
                    style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w800,
                        color: AppColors.mainColor,
                        fontFamily: "Almarai"),
                  ),
                  SizedBox(height: 10.h),
                  RisksDropDown(
                    hint: 'اختر نوع الخطر',
                    value:Take5Cubit.get(context).selectedType,
                    items: Take5Cubit.get(context).riskCategories.keys.toList(),
                    onChanged: (value) {
                      Take5Cubit.get(context).changeRiskType(value);
                    },
                  ),
                  if (Take5Cubit.get(context).selectedType == null) ...[
                    SizedBox(height: 16.h),
                    Text(
                      'يرجى اختيار نوع الخطر أولاً',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.redColor,
                        fontFamily: "Almarai",
                      ),
                    ),
                  ],
                  if (Take5Cubit.get(context).selectedType != null) ...[
                    SizedBox(height: 16.h),
                    Text(
                      'اسم الخطر',
                      style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w800,
                          color: AppColors.mainColor,
                          fontFamily: "Almarai"),
                    ),
                    SizedBox(height: 10.h),
                    RisksDropDown(
                      hint: 'اختر الخطر',
                      value: Take5Cubit.get(context).selectedRisk,
                      items: Take5Cubit.get(context).riskCategories[Take5Cubit.get(context).selectedType]!,
                      onChanged: (value) {
                        setState(() {
                          Take5Cubit.get(context). selectedRisk = value;
                          Take5Cubit.get(context).selectedSolutions.clear();
                        });
                      },
                    ),
                  ],
                  if (Take5Cubit.get(context).selectedRisk != null) ...[
                    SizedBox(height: 16.h),
                    Text(
                      'طرق التعامل مع الخطر',
                      style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w800,
                          color: AppColors.mainColor,
                          fontFamily: "Almarai"),
                    ),
                    ...Take5Cubit.get(context).riskSolutions[Take5Cubit.get(context).selectedRisk]!.map((solution) {
                      return CheckboxListTile(
                        fillColor:
                            MaterialStateProperty.resolveWith<Color>((states) {
                          if (states.contains(MaterialState.selected)) {
                            return AppColors.mainColor; // اللون عند التحديد
                          }
                          return Colors.white; // اللون عند عدم التحديد
                        }),
                        title: Text(solution,
                            style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                fontFamily: "Almarai")),
                        value: Take5Cubit.get(context).selectedSolutions.contains(solution),
                        onChanged: (bool? value) {
                          setState(() {
                            if (value == true) {
                              Take5Cubit.get(context).selectedSolutions.add(solution);
                            } else {
                              Take5Cubit.get(context).selectedSolutions.remove(solution);
                            }
                          });
                        },
                      );
                    }).toList(),
                    if (Take5Cubit.get(context).selectedSolutions.isNotEmpty) ...[
                      SizedBox(height: 10.h),
                      ActionButton(
                          text: 'إضافة الخطر',
                          color: AppColors.mainColor,
                          onPressed:Take5Cubit.get(context).addRisk),
                    ]
                  ],
                  SizedBox(height: 20.h),
                  if (Take5Cubit.get(context).selectedRisks.isNotEmpty) ...[
                    Divider(
                      indent: 50.w,
                      endIndent: 50.w,
                      thickness: 0.4,
                      color: AppColors.greyColor,
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      'المخاطر المختارة (${Take5Cubit.get(context).selectedRisks.length})',
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w800,
                        color: AppColors.mainColor,
                        fontFamily: "Almarai",
                      ),
                    ),
                    ...Take5Cubit.get(context).selectedRisks.asMap().entries.map((entry) {
                      int index = entry.key;
                      var risk = entry.value;
                      return Card(
                        elevation: 2,
                        color: Color(0xFFf9f9f9),
                        margin: EdgeInsets.symmetric(vertical: 10.h),
                        child: ListTile(
                          title: Text(risk['risk'],
                              style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.mainColor,
                                  fontFamily: "Almarai")),
                          subtitle: Text(
                              'طرق التعامل: ${risk['solutions'].join(', ')}',
                              style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.greyColor,
                                  fontFamily: "Almarai")),
                          trailing: IconButton(
                            icon: Icon(Icons.delete, color: AppColors.redColor),
                            onPressed: () => Take5Cubit.get(context).removeRisk(index),
                          ),
                        ),
                      );
                    }).toList(),
                  ],
                  SizedBox(height: 20.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ActionButton(
                          text: 'تخطي', color: Colors.grey, onPressed: () {}),
                      ActionButton(
                          text: 'التالي',
                          color: AppColors.mainColor,
                          onPressed: () {}),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
