import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/thems/app_colors.dart';

loadingAlertDialog(BuildContext context, {bool isDismissible = false}) {
  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (BuildContext context) {
      return WillPopScope(
        onWillPop: () async => false,
        child: AlertDialog(
          content: Row(
            children: [
              CircularProgressIndicator(color: AppColors.mainColor,),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16.w),
                child: Text("Loading".tr(),
                style:TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.mainColor,
                    fontFamily: "Almarai") ,),
              ),
            ],
          ),
        ),
      );
    },
  );
}
