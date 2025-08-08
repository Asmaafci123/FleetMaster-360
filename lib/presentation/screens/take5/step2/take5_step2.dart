import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/presentation/screens/home/home_screen.dart';
import 'package:fms/presentation/screens/splsh/splash-screen.dart';
import 'package:fms/presentation/screens/take5/step2/widgets/step2_view_body.dart';
import 'package:fms/presentation/screens/take5/widgets/headline.dart';
import 'package:fms/presentation/screens/take5/widgets/question.dart';
import 'package:fms/presentation/widgets/custom_drawer.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/thems/app_colors.dart';
import '../../../../logic/take5/take5_cubit.dart';
import '../../../../logic/take5/take5_state.dart';
import '../../../../utilis/dialogs/message_dialog.dart';
import '../../../helper.dart';
import '../../../widgets/custom_app_bar.dart';
import '../../../widgets/main_button.dart';
import '../../fuel/fuel_screen.dart';
import '../../notification/notification_screen.dart';

class Take5Step2Screen extends StatelessWidget {
  static const routeName = 'Take5Step2Screen';
  const Take5Step2Screen({super.key});

  @override
  Widget build(BuildContext context) {
  return WillPopScope(
    onWillPop: () async => false,
    child: Scaffold(
        backgroundColor: Colors.white,
        drawer:  const CustomDrawer(isAdmin: false,),
        appBar: CustomAppBar(
            title: "استعدادات ما بعد العمل",
            onMenuPressed: () {},
            onNotificationPressed: () {
              Navigator.of(context)
                  .pushReplacementNamed(NotificationScreen.routeName);
            }),
        body: Step2ViewBody()),
    );
  }
}