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
import 'package:fms/presentation/screens/take5/take5_step2.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';

import '../../../utilis/dialogs/message_dialog.dart';
import '../../widgets/custom_app_bar.dart';
import '../maintenance/widgets/time_unit.dart';

class UnloadingScreen extends StatefulWidget {
  static const routeName = 'UnloadingScreen';
  const UnloadingScreen({super.key});

  @override
  _UnloadingScreenState createState() => _UnloadingScreenState();
}

class _UnloadingScreenState extends State<UnloadingScreen> {



  String convertToArabicNumbers(int number) {
    final arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    return number.toString().split('').map((digit) {
      return arabicDigits[int.parse(digit)];
    }).join();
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
            Take5Cubit.get(context).saveStartTimeStep2();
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
        if(state is SaveStep2StartTimeSuccess)
          {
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
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: CustomAppBar(
              title: AppStrings.unloadCement.tr(),
              onMenuPressed: () {},
              onNotificationPressed: () {}),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding:EdgeInsets.symmetric(vertical: 16.0.h),
                  child: Text(
                    'أدخل كمية المادة واضغط "بدء التفريغ" للمتابعة.',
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
                    prefixIcon:
                        Icon(Icons.local_shipping, color: AppColors.greyColor),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          color: cubit. amountErrorText != null
                              ? Colors.red
                              : AppColors.mainColor,
                          width: 2.0.w),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          color:cubit. amountErrorText != null
                              ? Colors.red
                              : Colors.grey,
                          width: 1.0.w),
                    ),
                    hintText: 'مثال: ${AppConstants.take5dataModel?.locationQtyData?.remainingQty??0} طن',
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
                    errorText: cubit. amountErrorText, // عرض رسالة الخطأ
                  ),
                  style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                      fontFamily: "Almarai"),
                  keyboardType: TextInputType.number,
                  onChanged:(String value)
                  {
                    cubit.onAmountEntered( value);
                  },
                ),
                SizedBox(height: 20.h),
                if (cubit.showDetails) ...[
                  if (cubit.isUnloading) ...[
                    SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TimeUnit(
                            value: (cubit.elapsedSeconds) ~/ 3600,
                            unit: "ساعة",
                            dividerFlag: true),
                        SizedBox(width: 16.w),
                        TimeUnit(
                            value: (cubit.elapsedSeconds % 36000) ~/ 60,
                            unit: "دقيقة",
                            dividerFlag: true),
                        SizedBox(width: 16.w),
                        TimeUnit(
                            value: (cubit.elapsedSeconds)% 60,
                            unit: "ثانية",
                            dividerFlag: false),
                      ],
                    ),
                    SizedBox(height: 20.h),
                    ElevatedButton(
                      onPressed:()
                      {
                        cubit.saveTake5UnLoading();
                      },
                      child: Text(AppStrings.finishUnloading.tr(),
                          style: TextStyle(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              fontFamily: "Almarai")),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.mainColor,
                        padding: EdgeInsets.symmetric(
                            horizontal: 20.w, vertical: 12.h),
                      ),
                    )
                  ],
                  cubit.isUnloading == false
                      ? ElevatedButton(
                          onPressed: (){
                            cubit.startUnloading();
                          },
                          child: Text(
                            AppStrings.startUnloading.tr(),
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
        );
      },
    );
  }
}
