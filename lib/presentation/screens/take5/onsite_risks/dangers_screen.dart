import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_cubit.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_states.dart';
import 'package:fms/presentation/helper.dart';
import 'package:fms/presentation/listeners/conver_trip_listener.dart';
import 'package:fms/presentation/screens/take5/Step1/take5_step1.dart';
import 'package:fms/presentation/screens/take5/unloading/unloading_screen.dart';
import 'package:fms/presentation/screens/take5/onsite_risks/widgets/action_button.dart';
import 'package:fms/presentation/screens/take5/onsite_risks/widgets/category_drop_down.dart';
import 'package:fms/presentation/screens/take5/onsite_risks/widgets/danger_card.dart';
import 'package:fms/presentation/screens/take5/onsite_risks/widgets/risk_drop_down.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/thems/app_colors.dart';
import '../../../../logic/take5/take5_cubit.dart';
import '../../../../logic/take5/take5_state.dart';
import '../../../../utilis/dialogs/message_dialog.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/custom_drawer.dart';
import '../../notification/notification_screen.dart';
import '../loading/loading_screen.dart';

class RiskSelectionScreen extends StatefulWidget {
  static const routeName = 'RiskSelectionScreen';
  const RiskSelectionScreen({super.key});

  @override
  State<RiskSelectionScreen> createState() => _RiskSelectionScreenState();
}

class _RiskSelectionScreenState extends State<RiskSelectionScreen> {
  String screen = "";
  bool _calledOnce = false;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ConfirmConvertTripCubit, ConfirmConvertTripStates>(
      listener: confirmConvertTripListener,
      builder: (context, state) {
        return BlocConsumer<Take5Cubit, Take5States>(
          listener: (context, state) {
            if (state is AddSiteRiskSuccess) {}
            if (state is SaveTake5OnSiteRisksSuccess) {
              Take5Cubit.get(context).saveStep1FalseIds();
            }
            if (state is SaveStep1FalseIdsLoading) {
              loadingAlertDialog(context);
            }
            if (state is SaveStep1FalseIdsFail) {
              Navigator.of(context).pop();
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
            if (state is SaveStep1FalseIdsSuccess) {
              screen = state.screen ?? "";
              Navigator.pop(context);
              Take5Cubit.get(context).sendTake5Data(stage: 1);
            }
            if (state is SendTake5DataLoading) {
              loadingAlertDialog(context);
            }
            if (state is SendTake5DataFail) {
              Navigator.pop(context);
              if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
                showMessageDialog(
                    context: context,
                    isSucceeded: false,
                    message: state.message,
                    onPressedOk: () {
                      logOut(context, false);
                    });
              }else{
                showMessageDialog(
                    context: context,
                    isSucceeded: false,
                    message: state.message,
                    onPressedOk: () => Navigator.pushNamed(
                          context,
                          Take5Step1Screen.routeName,
                        ));
              }
            }
            if (state is SendTake5DataSuccess) {
              Navigator.pop(context);
             // bool? isConverted = true;
               bool? isConverted=state.sendTake5ResponseModel?.data?.isConverted;
              if (isConverted == true && !_calledOnce) {
                _calledOnce = true;
                ConfirmConvertTripCubit.get(context).confirmConvertTrip();
              } else {
                Navigator.of(context).pushReplacementNamed(screen);
              }
            }
          },
          builder: (context, state) {
            var cubit = Take5Cubit.get(context);
            return WillPopScope(
              onWillPop: () async => false,
              child: Scaffold(
                backgroundColor: Colors.white,
                drawer: const CustomDrawer(
                  isAdmin: false,
                ),
                appBar: CustomAppBar(
                    title: "المخاطر",
                    onMenuPressed: () {
                      Scaffold.of(context).openDrawer();
                    },
                    onNotificationPressed: () {
                      Navigator.of(context)
                          .pushNamed(NotificationScreen.routeName);
                    }),
                body: SingleChildScrollView(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.warning,
                              color: Colors.orange, size: 30.sp),
                          SizedBox(width: 4.w),
                          SizedBox(
                            width: 270.w, // عرض الصندوق الثابت
                            // ارتفاع الصندوق الثابت
                            child: FittedBox(
                              fit: BoxFit
                                  .scaleDown, // scaleDown يمنع التكبير فوق الحجم الطبيعي
                              alignment: Alignment.center,
                              child: Text(
                                'حدد المخاطر التي قد تواجهها أثناء العمل',
                                style: TextStyle(
                                    fontSize: 24.sp,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.mainColor,
                                    fontFamily: "Almarai"), // الأساس: حجم 20
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                      Text(
                        'نوع الخطر',
                        style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.mainColor,
                            fontFamily: "Almarai"),
                      ),
                      SizedBox(height: 10.h),
                      CategoryDropDown(
                        hint: 'اختر نوع الخطر',
                        value: Take5Cubit.get(context).selectedCategory,
                        items: Take5Cubit.get(context)
                            .onsiteRisksCategories
                            .toList(),
                        onChanged: (value) {
                          Take5Cubit.get(context)
                              .changeSelectedRiskCategory(value);
                        },
                      ),
                      if (Take5Cubit.get(context).selectedCategory == null) ...[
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
                      if (Take5Cubit.get(context).selectedCategory != null) ...[
                        SizedBox(height: 16.h),
                        Text(
                          'اسم الخطر',
                          style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.mainColor,
                              fontFamily: "Almarai"),
                        ),
                        SizedBox(height: 10.h),
                        RisksDropDown(
                          hint: 'اختر الخطر',
                          value: Take5Cubit.get(context).selectedRisk,
                          items: Take5Cubit.get(context)
                              .onSiteRisksBasedOnCategory,
                          onChanged: (value) {
                            Take5Cubit.get(context).changeSelectedRisk(value);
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
                        ...Take5Cubit.get(context)
                            .selectedRisk!
                            .waysToDealWithOnSiteRisk
                            .map((solution) {
                          return CheckboxListTile(
                            fillColor: MaterialStateProperty.resolveWith<Color>(
                                (states) {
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
                            value: Take5Cubit.get(context)
                                .selectedSolutions
                                .contains(solution),
                            onChanged: (bool? value) {
                              setState(() {
                                if (value == true) {
                                  Take5Cubit.get(context)
                                      .selectedSolutions
                                      .add(solution);
                                } else {
                                  Take5Cubit.get(context)
                                      .selectedSolutions
                                      .remove(solution);
                                }
                              });
                            },
                          );
                        }).toList(),
                        if (Take5Cubit.get(context)
                            .selectedSolutions
                            .isNotEmpty) ...[
                          SizedBox(height: 10.h),
                          ActionButton(
                              text: 'إضافة الخطر',
                              color: AppColors.mainColor,
                              onPressed: Take5Cubit.get(context).addRisk),
                        ]
                      ],
                      SizedBox(height: 20.h),
                      Take5Cubit.get(context).selectedRisks.isNotEmpty
                          ? Column(
                              children: List.generate(
                                  Take5Cubit.get(context).selectedRisks.length,
                                  (index) {
                                return DangerCard(
                                  onSiteRisk: Take5Cubit.get(context)
                                      .selectedRisks[index],
                                  onPressed: () {
                                    Take5Cubit.get(context).removeRisk(index);
                                  },
                                );
                              }),
                            )
                          : SizedBox(),
                      SizedBox(height: 20.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ActionButton(
                              text: 'تخطي',
                              color: Colors.grey,
                              onPressed: () {
                                Take5Cubit.get(context).saveStep1FalseIds();
                              }),
                          ActionButton(
                              text: 'التالي',
                              color: AppColors.mainColor,
                              onPressed: () {
                                cubit.saveTake5OnSiteRisks();
                              }),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
