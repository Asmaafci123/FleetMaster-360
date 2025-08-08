import 'package:flutter/material.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:geolocator/geolocator.dart';
import 'package:location/location.dart';
import 'package:permission_handler/permission_handler.dart';

Future<bool> hasLocationPermission() async {
  LocationPermission permission = await Geolocator.checkPermission();
  return permission == LocationPermission.always || permission == LocationPermission.whileInUse;
}

Future<void> requestBackgroundLocationPermission(BuildContext context) async {
  final loc = Location();

  // تحقق أن خدمة الموقع مفعلة فعليًا (مش permission بس)
  bool serviceEnabled = await loc.serviceEnabled();
  if (!serviceEnabled) {
    serviceEnabled = await loc.requestService(); // يطلب منه يشغل GPS
    if (!serviceEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColors.primaryDark,
          content: Text(
            'خدمة الموقع غير مفعّلة. يرجى تفعيلها من الإعدادات أو الشريط العلوي.',
            style: TextStyles.font14Medium(context)
                .copyWith(color: Colors.white),
          ),
        ),
      );
      return;
    }
  }
  // 1. أولًا: الموقع أثناء الاستخدام
  final whenInUseStatus = await Permission.locationWhenInUse.request();
  if (!whenInUseStatus.isGranted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.primaryDark,
        content: Text(
          'يجب منح صلاحية الموقع أثناء الاستخدام أولاً',
          style: TextStyles.font14Medium(context).copyWith(color: Colors.white),
        ),
      ),
    );
    return;
  }
  final alwaysStatus = await Permission.locationAlways.status;

  if (alwaysStatus.isGranted) {
    debugPrint('✔ صلاحية الموقع دائمًا مفعّلة');
    return;
  }
  final currentAlwaysStatus = await Permission.locationAlways.status;
  if (currentAlwaysStatus.isGranted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.primaryColor,
        content: Text(
          'تم منح صلاحية الموقع دائمًا',
          style: TextStyles.font14Medium(context).copyWith(color: Colors.white),
        ),
      ),
    );
  }
  else if (currentAlwaysStatus.isPermanentlyDenied) {
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(
          'صلاحية غير مفعلة',
          style: TextStyles.font18Bold(context)
              .copyWith(color: AppColors.primaryDark),
        ),
        content: Text(
          'لن نتمكن من تتبع الشاحنة في الخلفية إلا إذا منحت صلاحية الموقع دائمًا.\n\nيمكنك تفعيلها يدويًا من إعدادات التطبيق.',
          style: TextStyles.font14Regular(context),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'إلغاء',
              style: TextStyles.font14Medium(context)
                  .copyWith(color: AppColors.primaryColor),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings();
            },
            child: Text(
              'فتح الإعدادات',
              style: TextStyles.font14Medium(context)
                  .copyWith(color: AppColors.primaryColor),
            ),
          ),
        ],
      ),
    );
  }
  else {
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(
          'صلاحية الموقع في الخلفية مطلوبة',
          style: TextStyles.font18Bold(context).copyWith(color: AppColors.primaryDark),
        ),
        content: Text(
          'لم يتم منح صلاحية الموقع في الخلفية. لا يمكن تتبع الشاحنة إلا إذا تم تفعيل الصلاحية دائمًا.\n\nيرجى تفعيلها يدويًا من إعدادات التطبيق.',
          style: TextStyles.font14Regular(context),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'إلغاء',
              style: TextStyles.font14Medium(context).copyWith(color: AppColors.primaryColor),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings();
            },
            child: Text(
              'فتح الإعدادات',
              style: TextStyles.font14Medium(context).copyWith(color: AppColors.primaryColor),
            ),
          ),
        ],
      ),
    );
  }
}
