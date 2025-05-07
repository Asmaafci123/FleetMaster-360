import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:fms/data/repositories/app_rep.dart';
import 'package:fms/presentation/screens/user_login/user_login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../injection_container.dart';
import '../utilis/dialogs/message_dialog.dart';

Color getTimerColor(int elapsedTime) {
  if (elapsedTime < 300) return Colors.green; // أقل من 5 دقائق
  if (elapsedTime < 900) return Colors.orange; // أقل من 15 دقيقة
  return Colors.red; // أكثر من 15 دقيقة
}



void logOut(BuildContext context) async{
  //clear global cubits state
  // HomeCubit.get(context).clearData();
  final result = await sl<AppRepository>().clearUserData();
        result.fold((l) => print(l.message),
                (r) {
              final service = FlutterBackgroundService();
              service.invoke('stopService');
              showMessageDialog(context: context,
                  isSucceeded: true,
                  message: "Success Logout".tr(),
                  onPressedOk: () {
                    Navigator.of(context).pushNamedAndRemoveUntil(
                      UserLoginScreen.routeName,
                          (Route<dynamic> route) => false,
                      arguments: false
                    );
                  });
            });
  //clear FCM token
  //PushNotificationService.deleteDeviceToken();

  //clear cached data

  SharedPreferences.getInstance().then((value) async {
    await value.reload();
    return value.clear();
  });


}