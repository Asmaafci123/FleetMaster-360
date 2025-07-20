import 'package:flutter/material.dart';
import 'package:fms/presentation/screens/notification/notification_screen.dart';
import 'package:fms/presentation/screens/take5/mission/widgets/mission_view_body.dart';
import 'package:fms/presentation/widgets/custom_app_bar.dart';
import 'package:fms/presentation/widgets/custom_drawer.dart';


class MissionScreen extends StatelessWidget {
  static const routeName = 'MissionScreen';
  const MissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
          backgroundColor: Colors.white,
          drawer:  const CustomDrawer(isAdmin: false,),
          appBar: CustomAppBar(
              title: "تفاصيل المهمة",
              onMenuPressed: () {
                Scaffold.of(context).openDrawer();
              },
              onNotificationPressed: () {
                Navigator.of(context).pushNamed(NotificationScreen.routeName);
              }),
          body:MissionViewBody()
      ),
    );
  }
}
