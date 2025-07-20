import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/injection_container.dart';
import 'package:fms/logic/home/home_cubit.dart';
import 'package:fms/logic/home/home_states.dart';
import 'package:fms/presentation/screens/notification/notification_screen.dart';
import 'package:fms/presentation/screens/precheck_tools/widgets/precheck_tools_view_body.dart';
import 'package:fms/presentation/widgets/custom_app_bar.dart';
import 'package:fms/presentation/widgets/custom_drawer.dart';

class PreCheckToolsScreen extends StatelessWidget {
  static const routeName = 'PreCheckToolsScreen';
  const PreCheckToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => sl<HomeCubit>(),
        child: BlocBuilder<HomeCubit, HomeStates>(builder: (context, state) {
          final _cubit = HomeCubit.get(context);
          return Scaffold(
              backgroundColor: Color(0xFFf9f9f9),
              drawer: const CustomDrawer(
                isAdmin: false,
              ),
              appBar: CustomAppBar(
                title: _cubit.nextWidget == 0
                    ? "أدوات الأمان و العدة"
                    : _cubit.nextWidget == 1
                        ? "شنطة الاسعافات"
                        : "ادوات الامان والعدة",
                onMenuPressed: () {
                  Scaffold.of(context).openDrawer();
                },
                onNotificationPressed: () {
                  Navigator.of(context).pushNamed(NotificationScreen.routeName);
                },
                notificationCount: AppConstants.userUnSeenNotificationCount,
              ),
              body:const PreCheckToolsViewBody(),);
        }));
  }
}
