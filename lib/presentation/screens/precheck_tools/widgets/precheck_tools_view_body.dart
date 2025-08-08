import 'dart:developer';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_cubit.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_states.dart';
import 'package:fms/logic/home/home_cubit.dart';
import 'package:fms/logic/home/home_states.dart';
import 'package:fms/presentation/helper.dart';
import 'package:fms/presentation/listeners/conver_trip_listener.dart';
import 'package:fms/presentation/widgets/expiration_token_dialog.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import 'package:fms/utilis/dialogs/message_dialog.dart';
import 'custom_precheck_tools.dart';

class PreCheckToolsViewBody extends StatefulWidget {
  const PreCheckToolsViewBody({super.key});

  @override
  State<PreCheckToolsViewBody> createState() => _PreCheckToolsViewBodyState();
}

class _PreCheckToolsViewBodyState extends State<PreCheckToolsViewBody> {
  bind() async {
    await context
        .read<HomeCubit>()
        .getTools(int.parse(AppConstants.currentSubTrip?.tripId ?? ""));
  }

  @override
  void initState() {
    super.initState();
    bind();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ConfirmConvertTripCubit, ConfirmConvertTripStates>(
      listener: confirmConvertTripListener,
      builder: (context, state) {
        return BlocConsumer<HomeCubit, HomeStates>(listener: (context, state) {
          if (state is GetToolsLoading) {
            loadingAlertDialog(context);
          }
          if (state is GetToolsSuccess) {
            //Navigator.pop(context);
            print(state.getToolsResponseModel);
            final isConverted = state.getToolsResponseModel?.data.isConverted;
            //   bool isConverted =true;
            if (isConverted == true) {
              ConfirmConvertTripCubit.get(context).confirmConvertTrip();
            }
          }
          if (state is GetToolsFail) {
            if (Navigator.canPop(context)) Navigator.pop(context);
            if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
              showSessionExpiredDialog(
                  context: context,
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

          if (state is ChaneNextWidgetSuccess) {}
          if (state is PostToolsResultLoading) {
            loadingAlertDialog(context);
          }
          if (state is PostToolsResultSuccess) {
            Navigator.pop(context);
            // ✅ check isConverted & _calledOnce
            final isConverted =
                state.postToolsResultResponseModel?.data.isConverted;
            //   bool isConverted =true;
            if (isConverted == true) {
              ConfirmConvertTripCubit.get(context).confirmConvertTrip();
            } else {
              String? screen = state.postToolsResultResponseModel?.data.route;
              if (screen != null && screen.trim().isNotEmpty) {
                Navigator.pushNamed(context, screen);
              } else {
                Navigator.pop(context);
              }
            }
          }
          if (state is PostToolsResultFail) {
            Navigator.pop(context);
            if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
              showSessionExpiredDialog(
                  context: context,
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
        }, builder: (context, state) {
          return CustomPreCheckTools();
        });
      },
    );
  }
}
