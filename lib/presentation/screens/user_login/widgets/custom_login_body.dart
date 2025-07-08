import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/logic/user/user_cubit.dart';
import 'package:fms/logic/user/user_state.dart';
import 'package:fms/presentation/screens/home/home_screen.dart';
import 'package:fms/presentation/screens/plant_maintenance_screen/plant_maintenance_screen.dart';
import 'package:fms/presentation/screens/terms_and_conditions/terms_and_conditions_screen.dart';
import 'package:fms/presentation/screens/truck_login/truck_login_screen.dart';
import 'package:fms/presentation/widgets/main_button.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import 'package:fms/utilis/dialogs/message_dialog.dart';
import 'login_form.dart';

class CustomLoginBody extends StatelessWidget {
  final bool isAdmin;
  final GlobalKey<FormState> formKey;
  const CustomLoginBody(
      {super.key, required this.isAdmin, required this.formKey});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UserCubit, UserStates>(
      listener: (BuildContext context, UserStates state) {
        if (state is LoginUserLoading) {
          loadingAlertDialog(context);
        }
        if (state is LoginUserFail) {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }
          showMessageDialog(
              context: context, message: state.message, isSucceeded: false);
        }
        if (state is LoginUserSuccess) {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }
          if (isAdmin) {
            context.read<UserCubit>().getUserInfo();
          } else {
            if (AppConstants.termsAndConditionsAccept == true) {
              if (AppConstants.plantMaintenanceStartTime != null) {
                Navigator.of(context).pushNamedAndRemoveUntil(
                    PlantMaintenanceScreen.routeName,
                    (Route<dynamic> route) => false);
              } else {
                Navigator.of(context).pushNamedAndRemoveUntil(
                    TripsScreen.routeName, (Route<dynamic> route) => false);
              }
            } else {
              Navigator.of(context)
                  .pushNamed(TermsAndConditionsScreen.routeName, arguments: {
                'navigationFrom': false,
                'isAdmin': false,
              });
            }
          }
        }
        if (state is GetUserInfoLoading) {
          loadingAlertDialog(context);
        }
        if (state is GetUserInfoFail) {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }
          showMessageDialog(
              context: context, message: state.message, isSucceeded: false);
        }
        if (state is GetUserInfoSuccess) {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }
          if (AppConstants.termsAndConditionsAccept == true) {
            Navigator.of(context).pushNamedAndRemoveUntil(
                TruckSelectionScreen.routeName,
                (Route<dynamic> route) => false);
          } else {
            Navigator.of(context)
                .pushNamed(TermsAndConditionsScreen.routeName, arguments: {
              'navigationFrom': false,
              'isAdmin': true,
            });
          }
        }
      },
      builder: (context, state) {
        final userCubit = context.read<UserCubit>();
        return Column(
          children: [
            LoginForm(
              formKey: formKey,
              userNameController: userCubit.serialNumberController,
              passwordController: userCubit.passwordController,
              isTextVisible: userCubit.isTextVisible,
              errorMessage: userCubit.errorMessage,
              suffixOnPressed: () =>
                  userCubit.changeTextVisibility(!userCubit.isTextVisible),
            ),
            MainButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  context.read<UserCubit>().loginUser(isAdmin);
                }
              },
              title: AppStrings.login.tr(),
            ),
          ],
        );
      },
    );
  }
}
