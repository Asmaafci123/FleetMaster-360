import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/logic/take5/take5_cubit.dart';
import 'package:fms/logic/take5/take5_state.dart';
import 'package:fms/presentation/screens/take5/step2/take5_step2.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import 'package:lottie/lottie.dart';

import '../../../../utilis/dialogs/message_dialog.dart';
import '../../../helper.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/custom_drawer.dart';
import '../../maintenance/widgets/time_unit.dart';
import '../../notification/notification_screen.dart';

class LoadingScreen extends StatefulWidget {
  static const routeName = 'LoadingScreen';
  const LoadingScreen({super.key});

  @override
  _LoadingScreenState createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  String convertToArabicNumbers(int number) {
    final arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    return number.toString().split('').map((digit) {
      return arabicDigits[int.parse(digit)];
    }).join();
  }

  @override
  void initState() {
    super.initState();

    final cubit = Take5Cubit.get(context);

    if (AppConstants.loadingUnLoadingDateTime != null) {
      cubit.startUnloading();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<Take5Cubit, Take5States>(
      listener: (context, state) {
        if(state is StartUnLoadingSuccess){}
        if(state is SaveTake5UnLoadingLoading)
        {
          loadingAlertDialog(context);
        }
        if(state is SaveTake5UnLoadingSuccess)
        {
          Navigator.pop(context);
          Take5Cubit.get(context).startUnloading();
        }
        if(state is SaveTake5UnLoadingFail)
        {
          Navigator.pop(context);
          if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
            showMessageDialog(
                context: context,
                isSucceeded: false,
                message: state.message,
                onPressedOk: () {
                  logOut(context,false);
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
        if(state is SaveStep2StartTimeSuccess)
        {
          Navigator.pop(context);
          Take5Cubit.get(context).sendTake5Data(stage: 2);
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
          } else {
            showMessageDialog(
              context: context,
              isSucceeded: false,
              message: state.message,
              //onPressedOk: () => Navigator.pop(context),
            );
          }
        }
        if (state is SendTake5DataSuccess) {
          Navigator.of(context).pushReplacement(
            PageRouteBuilder(
              transitionDuration: Duration(milliseconds: 500),
              pageBuilder: (_, __, ___) => Take5Step2Screen(),
              transitionsBuilder: (_, animation, __, child) {
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 1), // يبدأ من الأسفل
                    end: Offset.zero,
                  ).animate(CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOut,
                  )),
                  child: child,
                );
              },
            ),
          );
        }
      },
      builder: (context, state) {
        var cubit = Take5Cubit.get(context);
        return WillPopScope(
          onWillPop: () async => false,
          child: Scaffold(
            backgroundColor: Colors.white,
            drawer: CustomDrawer(),
            appBar: CustomAppBar(
                title: "تفاصيل التحميل",
                onMenuPressed: () {
                  Scaffold.of(context).openDrawer();
                },
                onNotificationPressed: () {
                  Navigator.of(context).pushNamed(NotificationScreen.routeName);
                }),
            body: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (AppConstants.loadingUnLoadingDateTime == null) ...[
                      AppConstants.currentSubTrip?.tripType != 3
                          ? Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(vertical: 16.0.h),
                                  child: Text(
                                    'أدخل كمية المادة واضغط "بدء التحميل" للمتابعة.',
                                    style: TextStyle(
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.mainColor,
                                      fontFamily: "Almarai",
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                SizedBox(height: 10.h),
                                TextField(
                                  controller: cubit.receivedQtyController,
                                  decoration: InputDecoration(
                                    labelText: 'أدخل كمية المادة',
                                    labelStyle: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.greyColor,
                                        fontFamily: "Almarai"),
                                    border: OutlineInputBorder(),
                                    filled: true,
                                    fillColor: Colors.white,
                                    prefixIcon: Icon(Icons.local_shipping,
                                        color: AppColors.greyColor),
                                    suffix: Padding(
                                      padding: EdgeInsets.only(right: 8.w),
                                      child: Text(
                                        "طن",
                                        style: TextStyle(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.greyColor,
                                            fontFamily: "Almarai"),
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: cubit.amountErrorText != null
                                              ? Colors.red
                                              : AppColors.mainColor,
                                          width: 2.0.w),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                          color: cubit.amountErrorText != null
                                              ? Colors.red
                                              : Colors.grey,
                                          width: 1.0.w),
                                    ),
                                    hintText:
                                        'مثال: ${AppConstants.take5dataModel?.locationQtyData?.remainingQty ?? 0} طن',
                                    hintStyle: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.greyColor,
                                        fontFamily: "Almarai"),
                                    errorStyle: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.redColor,
                                        fontFamily: "Almarai"),
                                    errorText:
                                        cubit.amountErrorText, // عرض رسالة الخطأ
                                  ),
                                  style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: "Almarai"),
                                  keyboardType: TextInputType.number,
                                  onChanged: (String value) {
                                    cubit.onAmountEntered(value);
                                  },
                                ),
                                SizedBox(height: 20.h),
                              ],
                            )
                          : Center(
                            child: ElevatedButton(
                                onPressed: () {
                                  cubit.saveTake5UnLoading();
                                },
                                child: Text(
                                  "بدء المهمة",
                                  style: TextStyle(
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                      fontFamily: "Almarai"),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.mainColor,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 20.w, vertical: 12.h),
                                ),
                              ),
                          ),
                    ],
                    if (cubit.showDetails) ...[
                      if (AppConstants.loadingUnLoadingDateTime != null) ...[
                        SizedBox(height: 10.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TimeUnit(
                                value: (cubit
                                        .elapsedTimeLoadingUnLoading.inSeconds) ~/
                                    3600,
                                unit: "ساعة",
                                dividerFlag: true),
                            SizedBox(width: 16.w),
                            TimeUnit(
                                value:
                                    (cubit.elapsedTimeLoadingUnLoading.inSeconds %
                                            36000) ~/
                                        60,
                                unit: "دقيقة",
                                dividerFlag: true),
                            SizedBox(width: 16.w),
                            TimeUnit(
                                value: (cubit
                                        .elapsedTimeLoadingUnLoading.inSeconds) %
                                    60,
                                unit: "ثانية",
                                dividerFlag: false),
                          ],
                        ),
                        AppConstants.currentSubTrip?.tripType != 3
                            ? Column(
                                children: [
                                  SizedBox(height: 20.h),
                                  Lottie.asset('assets/animations/loading.json',
                                      height: 250),
                                  SizedBox(height: 20.h),
                                ],
                              )
                            : SizedBox(),
                        SizedBox(height: 20.h),
                        ElevatedButton.icon(
                          icon: Icon(
                            Icons.check_circle_outline,
                            color: Colors.white,
                            size: 25.sp,
                          ),
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (_) => AlertDialog(
                                backgroundColor: Colors.white,

                                title: Center(
                                  child: Text("تأكيد",
                                      style: TextStyle(
                                          fontSize: 20.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.mainColor,
                                          fontFamily: "Almarai")),
                                ),
                                content: AppConstants.currentSubTrip?.tripType != 3?SingleChildScrollView(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      TextField(
                                        controller: cubit.receivedQtyController,
                                        decoration: InputDecoration(
                                          labelText: 'أدخل كمية المادة',
                                          labelStyle: TextStyle(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.greyColor,
                                              fontFamily: "Almarai"),
                                          border: OutlineInputBorder(),
                                          filled: true,
                                          fillColor: Colors.white,
                                          prefixIcon: Icon(Icons.local_shipping,
                                              color: AppColors.greyColor),
                                          suffix: Padding(
                                            padding: EdgeInsets.only(right: 8.w),
                                            child: Text(
                                              "طن",
                                              style: TextStyle(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w400,
                                                  color: AppColors.greyColor,
                                                  fontFamily: "Almarai"),
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                                color: cubit.amountErrorText != null
                                                    ? Colors.red
                                                    : AppColors.mainColor,
                                                width: 2.0.w),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                                color: cubit.amountErrorText != null
                                                    ? Colors.red
                                                    : Colors.grey,
                                                width: 1.0.w),
                                          ),
                                          hintText:
                                          'مثال: ${AppConstants.take5dataModel?.locationQtyData?.remainingQty ?? 0} طن',
                                          hintStyle: TextStyle(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.greyColor,
                                              fontFamily: "Almarai"),
                                          errorStyle: TextStyle(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.redColor,
                                              fontFamily: "Almarai"),
                                          errorText:
                                          cubit.amountErrorText, // عرض رسالة الخطأ
                                        ),
                                        style: TextStyle(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w400,
                                            fontFamily: "Almarai"),
                                        keyboardType: TextInputType.number,
                                        onChanged: (String value) {
                                          cubit.onAmountEntered(value);
                                        },
                                      ),
                                      SizedBox(
                                        height: 20.h,
                                      ),
                                      Text(
                                        "هل أنت متأكد من إنهاء عملية التحميل؟",
                                          style: TextStyle(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.greyColor,
                                              fontFamily: "Almarai")),
                                    ],
                                  ),
                                ):Text(
                                    "هل أنت متأكد من إنهاء المهمة؟",
                                    style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.greyColor,
                                        fontFamily: "Almarai")),
                                actions: [
                                  TextButton(
                                    child: Text(
                                      "إلغاء",
                                      style: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.redColor,
                                          fontFamily: "Almarai"),
                                    ),
                                    onPressed: () => Navigator.pop(context),
                                  ),
                                  TextButton(
                                    child: Text(
                                      "نعم",
                                      style: TextStyle(
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.green,
                                          fontFamily: "Almarai"),
                                    ),
                                    onPressed: () {
                                      Navigator.pop(context);
                                      cubit.saveStartTimeStep2();
                                    },
                                  ),
                                ],
                              ),
                            );
                          },
                          label: Text(
                              AppConstants.currentSubTrip?.tripType != 3
                                  ? "انهاء التحميل"
                                  : "انهاء المهمة",
                              style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  fontFamily: "Almarai")),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.w, vertical: 12.h),
                          ),
                        )
                      ],
                      (AppConstants.currentSubTrip?.tripType != 3 &&
                          AppConstants.loadingUnLoadingDateTime == null)
                          ? ElevatedButton(
                              onPressed: () {
                             //   cubit.startUnloading();
                                cubit.saveTake5UnLoading();
                              },
                              child: Text(
                                "بدء التحميل",
                                style: TextStyle(
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                    fontFamily: "Almarai"),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.mainColor,
                                padding: EdgeInsets.symmetric(
                                    horizontal: 20.w, vertical: 12.h),
                              ),
                            )
                          : SizedBox(),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
