import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/core/thems/app_colors.dart';

import '../../widgets/custom_app_bar.dart';
import '../maintenance/widgets/time_unit.dart';

class UnloadingScreen extends StatefulWidget {
  static const routeName = 'UnloadingScreen';
  const UnloadingScreen({super.key});

  @override
  _UnloadingScreenState createState() => _UnloadingScreenState();
}

class _UnloadingScreenState extends State<UnloadingScreen> {
  bool isUnloading = false;
  double progress = 0.0;
  bool showDetails = false;
  TextEditingController amountController = TextEditingController();
  // void startUnloading() {
  //   setState(() {
  //     isUnloading = true;
  //     progress = 0.3;
  //   });
  // }

  void finishUnloading() {
    _timer?.cancel();
    setState(() {
      progress = 1.0;
      isUnloading = false;
    });
  }

  void onAmountEntered(String value) {
    if (value.isNotEmpty) {
      setState(() {
        showDetails = true;
      });
    }
  }

  Timer? _timer;
  int _elapsedSeconds = 0;
  void startUnloading() {
    setState(() {
      isUnloading = true;
      progress = 0.3;
      _elapsedSeconds = 0; // إعادة ضبط الوقت
    });

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _elapsedSeconds++;
      });
    });
  }

  String _formatElapsedTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$secs';
  }

  String convertToArabicNumbers(int number) {
    final arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    return number.toString().split('').map((digit) {
      return arabicDigits[int.parse(digit)];
    }).join();
  }

  @override
  Widget build(BuildContext context) {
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
              padding: const EdgeInsets.symmetric(vertical: 16.0),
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
              controller: amountController,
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
                  borderSide:
                      BorderSide(color: AppColors.mainColor, width: 2.0.w),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey, width: 1.0.w),
                ),
                hintText: 'مثال: 500 كجم',
                hintStyle: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.greyColor,
                    fontFamily: "Almarai"),
              ),
              keyboardType: TextInputType.number,
              onChanged:(String value)
              {
                onAmountEntered(value);
              },
            ),
            SizedBox(height: 20.h),
            if (showDetails) ...[
              if (isUnloading) ...[
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TimeUnit(value:_elapsedSeconds ~/ 3600,unit:  "ساعة",dividerFlag:  true),
                    SizedBox(width: 16.w),
                    TimeUnit(value:_elapsedSeconds % 3600 ~/ 60,unit:  "دقيقة",dividerFlag:  true),
                    SizedBox(width: 16.w),
                    TimeUnit(value:_elapsedSeconds % 60,unit:  "ثانية", dividerFlag: false),
                  ],
                ),
                SizedBox(height: 20.h),
                ElevatedButton(
                  onPressed: finishUnloading,
                  child: Text(AppStrings.finishUnloading.tr(),
                      style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          fontFamily: "Almarai")),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.mainColor,
                    padding:
                        EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                  ),
                )
              ],
              isUnloading == false
                  ? ElevatedButton(
                      onPressed: startUnloading,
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
  }
}
