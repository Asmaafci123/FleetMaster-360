import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/utils/app_styles.dart';

import '../../core/constants/app_strings.dart';
import '../../core/thems/app_colors.dart';

showMessageDialog(
    {required BuildContext context,
    String? message,
    required bool isSucceeded,
    VoidCallback? onPressedOk,
    bool? warning}) {
  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (BuildContext context) {
      return WillPopScope(
        onWillPop: () async => false,
        child: Dialog(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0.r)),
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.topCenter,
              children: [
                SizedBox(
                  height: 230.h,
                  width: 372.w,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(10.w, 60.h, 10.w, 20.h),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          warning == true
                              ? Text(
                                  "warning".tr(),
                                  style: TextStyles.font24Medium(
                                    context,
                                  ).copyWith(
                                      color: isSucceeded
                                          ? AppColors.primaryDark
                                          : AppColors.redColor),
                                )
                              : Text(
                                  isSucceeded
                                      ? 'Succeeded'.tr()
                                      : message == "there is no notes".tr() ||
                                              message ==
                                                  "there is no dangers".tr()
                                          ? "warning".tr()
                                          : 'Failed'.tr(),
                                  style: TextStyles.font24Medium(
                                    context,
                                  ).copyWith(
                                      color: isSucceeded
                                          ? AppColors.primaryDark
                                          : AppColors.redColor),
                                ),
                          Text(
                            message ==
                                    AppStrings.processIsWrongTripIsNotExit.tr()
                                ? "حدث تعديل فى بيانات الرحلة"
                                : message ?? '',
                            textAlign: TextAlign.center,
                            style: TextStyles.font20Medium(
                              context,
                            ).copyWith(color: AppColors.primaryDark),
                            overflow: TextOverflow.ellipsis,
                            softWrap: true,
                            maxLines: 3,
                          ),
                          const Spacer(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: 100.w,
                                height: 50.h,
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                    onPressedOk?.call();
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: isSucceeded
                                        ? AppColors.mainColor
                                        : AppColors.redColor,
                                  ),
                                  child: Text(
                                    message == "there is no notes".tr() ||
                                            message ==
                                                "there is no dangers".tr()
                                        ? "next".tr()
                                        : "Ok".tr(),
                                    style: TextStyles.font24Medium(
                                      context,
                                    ).copyWith(color: Colors.white),
                                  ),
                                ),
                              ),
                              message == "there is no notes".tr() ||
                                      message == "there is no dangers".tr()
                                  ? const Spacer()
                                  : Container(),
                              message == "there is no notes".tr() ||
                                      message == "there is no dangers".tr()
                                  ? SizedBox(
                                      width: 100.w,
                                      height: 50.h,
                                      child: ElevatedButton(
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: isSucceeded
                                              ? AppColors.mainColor
                                              : AppColors.redColor,
                                        ),
                                        child: Text(
                                          "back".tr(),
                                          style: TextStyles.font24Medium(
                                            context,
                                          ).copyWith(color:Colors.white),
                                        ),
                                      ),
                                    )
                                  : Container(),
                            ],
                          )
                        ]),
                  ),
                ),
                Positioned(
                    top: -50.h,
                    child: isSucceeded
                        ? CircleAvatar(
                            backgroundColor: AppColors.mainColor,
                            radius: 50.r,
                            child: Icon(
                              Icons.verified_user,
                              color: Colors.white,
                              size: 50.h,
                            ),
                          )
                        : CircleAvatar(
                            backgroundColor: AppColors.redColor,
                            radius: 50.r,
                            child: Icon(
                              Icons.privacy_tip,
                              color: Colors.white,
                              size: 50.h,
                            ),
                          )),
              ],
            )),
      );
    },
  );
}
