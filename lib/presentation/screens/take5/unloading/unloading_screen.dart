import 'package:flutter/material.dart';
import 'package:fms/presentation/screens/notification/notification_screen.dart';
import 'package:fms/presentation/screens/take5/unloading/widgets/unloading_view_body.dart';
import 'package:fms/presentation/widgets/custom_app_bar.dart';
import 'package:fms/presentation/widgets/custom_drawer.dart';

class UnloadingScreen extends StatelessWidget {
  static const routeName = 'UnloadingScreen';
  const UnloadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: Colors.white,
        drawer:  const CustomDrawer(isAdmin: false,),
        appBar: CustomAppBar(
            title: "تعتيق الحمولة",
            onMenuPressed: () {
              Scaffold.of(context).openDrawer();
            },
            onNotificationPressed: () {
              Navigator.of(context).pushNamed(NotificationScreen.routeName);
            }),
        body:UnloadingViewBody()
      ),
    );
  }
}
