import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/logic/home/home_states.dart';
import 'package:fms/presentation/screens/precheck_tools/widgets/firstAidKit.dart';
import 'package:fms/presentation/screens/precheck_tools/widgets/mantenance_tools.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/thems/app_colors.dart';
import '../../../injection_container.dart';
import '../../../logic/home/home_cubit.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../widgets/custom_app_bar.dart';
import '../precheck/precheck_screen.dart';

class PreCheckToolsScreen extends StatefulWidget {
  static const routeName = 'PreCheckToolsScreen';
  const PreCheckToolsScreen({super.key});

  @override
  State<PreCheckToolsScreen> createState() => _PreCheckToolsScreenState();
}

class _PreCheckToolsScreenState extends State<PreCheckToolsScreen> {
  int nextWidget = 0;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<HomeCubit>()
        ..getTools(int.parse(AppConstants.currentSubTrip?.tripId ?? "")),
      child: BlocConsumer<HomeCubit, HomeStates>(
        listener: (context, state) {
          if(state is GetToolsFail)
          {
            if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
              showMessageDialog(
                  context: context,
                  isSucceeded: false,
                  message: state.message,
                  onPressedOk: () {
                    // logOut(context);
                  });
            } else {
              showMessageDialog(
                context: context,
                isSucceeded: false,
                message: state.message,
                //onPressedOk: () => Navigator.pop(context),
              );
            }
          }
          if(state is PostToolsResultSuccess)
            {
              Navigator.pushNamed(context,PreCheckScreen.routeName);
            }
          if(state is PostToolsResultFail)
            {
              if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
                showMessageDialog(
                    context: context,
                    isSucceeded: false,
                    message: state.message,
                    onPressedOk: () {
                      // logOut(context);
                    });
              } else {
                showMessageDialog(
                  context: context,
                  isSucceeded: false,
                  message: state.message,
                  //onPressedOk: () => Navigator.pop(context),
                );
              }
            }
        },
        builder: (context, state) {
          var _cubit = HomeCubit.get(context);
          return Scaffold(
            backgroundColor: Color(0xFFf9f9f9),
            appBar: CustomAppBar(
                title:
                    nextWidget == 0 ? "أدوات الأمان و العدة" : "شنطة الاسعافات",
                onMenuPressed: () {},
                onNotificationPressed: () {}),
            body: state is GetToolsLoading
                ? Scaffold(
                    backgroundColor: Color(0xFFF9F9F9),
                    body: Center(
                      child: CircularProgressIndicator(
                        color: AppColors.mainColor,
                      ),
                    ),
                  )
                : SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 16.h),
                      child: Column(
                        children: [
                          nextWidget == 0
                              ? MaintenanceTools(
                                  tools: _cubit.tools,
                                )
                              : FirstAidKit(firstAidKit: _cubit.firstAidKit,),
                          SizedBox(height: 20.h),
                          ElevatedButton.icon(
                            onPressed: () {
                              if (nextWidget == 0) {
                                setState(() {
                                  nextWidget = 1;
                                });
                              } else if (nextWidget == 1) {
                                _cubit.postToolsResult(); // أول ضغطة فقط
                                Navigator.pushNamed(context, PreCheckScreen.routeName); // الضغطة التالية
                              }
                            },
                            // icon: Icon(Icons.add, color: Colors.white,size: 20.sp,),
                            label: Text("التالى",
                                style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 18.sp,
                                    fontFamily: "Almarai",
                                    height: .5.h,
                                    color: Colors.white)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.mainColor,
                              minimumSize: Size(double.infinity, 45.h),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
          );
        },
      ),
    );
  }
}
