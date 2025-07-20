import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/presentation/screens/precheck/widgets/precheck_view_body.dart';
import '../../../injection_container.dart';
import '../../../logic/home/home_cubit.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_drawer.dart';
import '../notification/notification_screen.dart';

class PreCheckScreen extends StatelessWidget {
  static const routeName = 'PreCheckScreen';
  const PreCheckScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<HomeCubit>()..getPreCheckQuestions(),
      child: Scaffold(
          backgroundColor: Colors.white,
          drawer: const CustomDrawer(isAdmin: false,),
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(kToolbarHeight),
            child: Builder(
              builder: (context) => CustomAppBar(
                  title: AppStrings.preCheck.tr(),
                onMenuPressed: () {
                  Scaffold.of(context).openDrawer();
                },
                  onNotificationPressed: () {
                    Navigator.of(context)
                        .pushNamed(NotificationScreen.routeName);
                  }
              ),
            ),
          ),
          body: const PreCheckViewBody()),
    );
  }
}