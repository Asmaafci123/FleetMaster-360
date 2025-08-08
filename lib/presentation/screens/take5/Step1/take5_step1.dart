import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/presentation/screens/notification/notification_screen.dart';
import 'package:fms/presentation/screens/take5/Step1/widgets/step1_view_body.dart';
import 'package:fms/presentation/widgets/custom_app_bar.dart';
import 'package:fms/presentation/widgets/custom_drawer.dart';

class Take5Step1Screen extends StatelessWidget {
  static const routeName = 'Take5Step1Screen';
  const Take5Step1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      drawer:  const CustomDrawer(isAdmin: false,),
      appBar: CustomAppBar(
          title: "الفحص الأولي للموقع",
          onMenuPressed: () {
            Scaffold.of(context).openDrawer();
          },
          onNotificationPressed: () {
            Navigator.of(context).pushNamed(NotificationScreen.routeName);
          }),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 15.w),
        child: const Step1ViewBody()
      ),
    );
  }
}
