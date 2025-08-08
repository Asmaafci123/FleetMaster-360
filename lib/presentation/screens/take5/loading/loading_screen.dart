import 'package:flutter/material.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/logic/take5/take5_cubit.dart';
import 'package:fms/presentation/screens/notification/notification_screen.dart';
import 'package:fms/presentation/screens/take5/loading/widgets/loading_view_body.dart';
import 'package:fms/presentation/widgets/custom_app_bar.dart';
import 'package:fms/presentation/widgets/custom_drawer.dart';


class LoadingScreen extends StatefulWidget {
  static const routeName = 'LoadingScreen';
  const LoadingScreen({super.key});

  @override
  _LoadingScreenState createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {

  @override
  void initState() {
    super.initState();
    final cubit = Take5Cubit.get(context);

    if (AppConstants.loadingUnLoadingDateTime != null) {
      cubit.startTake5Operation();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        drawer: const CustomDrawer(
          isAdmin: false,
        ),
        appBar: CustomAppBar(
            title: "تفاصيل التحميل",
            onMenuPressed: () {
              Scaffold.of(context).openDrawer();
            },
            onNotificationPressed: () {
              Navigator.of(context).pushNamed(NotificationScreen.routeName);
            }),
        body: LoadingViewBody());
  }
}
