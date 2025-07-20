import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_cubit.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_states.dart';
import 'package:fms/logic/home/home_cubit.dart';
import 'package:fms/logic/home/home_states.dart';
import 'package:fms/presentation/helper.dart';
import 'package:fms/presentation/listeners/conver_trip_listener.dart';
import 'package:fms/presentation/widgets/main_button.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import 'package:fms/utilis/dialogs/message_dialog.dart';
import 'firstAidKit.dart';
import 'mantenance_tools.dart';

class CustomPreCheckTools extends StatefulWidget {
  const CustomPreCheckTools({super.key});

  @override
  State<CustomPreCheckTools> createState() => _CustomPreCheckToolsState();
}

class _CustomPreCheckToolsState extends State<CustomPreCheckTools> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ConfirmConvertTripCubit, ConfirmConvertTripStates>(
      listener: confirmConvertTripListener,
      builder: (context, state) {
        return BlocConsumer<HomeCubit, HomeStates>(
          listener: (context, state) {
            if (state is ChaneNextWidgetSuccess) {
              // if (state.next == 1) {
              //   HomeCubit.get(context).postToolsResult();
              // }
            }
            if (state is PostToolsResultLoading) {
              loadingAlertDialog(context);
            }
            if (state is PostToolsResultSuccess) {
              Navigator.pop(context);
              // ✅ check isConverted & _calledOnce
             final isConverted =state.postToolsResultResponseModel?.data.isConverted;
           //   bool isConverted =true;
              if (isConverted == true) {
                ConfirmConvertTripCubit.get(context).confirmConvertTrip();
              }
              else
              {
                String? screen = state.postToolsResultResponseModel?.data.route;
                if (screen != null && screen
                    .trim()
                    .isNotEmpty) {
                  Navigator.pushNamed(context, screen);
                } else {
                  Navigator.pop(context);
                }
              }
            }
            if (state is PostToolsResultFail) {
              Navigator.pop(context);
              if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
                showMessageDialog(
                    context: context,
                    isSucceeded: false,
                    message: state.message,
                    onPressedOk: () {
                      logOut(context, false);
                    });
              } else {
                showMessageDialog(
                  context: context,
                  isSucceeded: false,
                  message: state.message,
                );
              }
            }
          },
          builder: (context, state) {
            final _cubit = HomeCubit.get(context);
            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                child: Column(
                  children: [
                    _cubit.nextWidget == 0
                        ? MaintenanceTools(
                      tools: _cubit.tools,
                    )
                        : FirstAidKit(
                      firstAidKit: _cubit.firstAidKit,
                    ),
                    SizedBox(height: 20.h),
                    MainButton(title:"التالى",onPressed:() {
                      if (_cubit.nextWidget == 0) {
                        _cubit.chaneNextWidget();
                      } else {
                        _cubit.postToolsResult();
                      }
                    },),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
