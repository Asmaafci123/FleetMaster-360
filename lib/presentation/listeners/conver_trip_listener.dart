import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_states.dart';
import 'package:fms/presentation/helper.dart';
import 'package:fms/utilis/dialogs/convert_dialog.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import 'package:fms/utilis/dialogs/message_dialog.dart';

bool _isLoadingDialogShown = false;

void showLoadingDialog(BuildContext context) {
  if (!_isLoadingDialogShown) {
    _isLoadingDialogShown = true;
    loadingAlertDialog(context);
  }
}

void hideLoadingDialog(BuildContext context) {
  if (_isLoadingDialogShown) {
    _isLoadingDialogShown = false;
    if (Navigator.canPop(context)) {
      try {
        Navigator.of(context, rootNavigator: true).pop();
      } catch (e) {
        // ignore silently
      }
    }
  }
}


void confirmConvertTripListener(
    BuildContext context, ConfirmConvertTripStates state) {
  if (state is ConfirmConvertTripLoading) {
    showLoadingDialog(context);
  } else if (state is ConfirmConvertTripSuccess) {
    hideLoadingDialog(context);
    showConvertTripDialog(
      context: context,
    );
  } else if (state is ConfirmConvertTripFail) {
    hideLoadingDialog(context);
    if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
      showMessageDialog(
        context: context,
        isSucceeded: false,
        message: state.message,
        onPressedOk: () {
          logOut(context, false);
        },
      );
    } else {
      showMessageDialog(
        context: context,
        isSucceeded: false,
        message: state.message,
      );
    }
  }
}
