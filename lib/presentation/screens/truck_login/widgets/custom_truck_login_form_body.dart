import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/logic/truck_installations/truck_cubit.dart';
import 'package:fms/logic/truck_installations/truck_states.dart';
import 'package:fms/presentation/helper.dart';
import 'package:fms/presentation/screens/truck_login/widgets/place_holder.dart';
import 'package:fms/presentation/screens/user_login/user_login_screen.dart';
import 'package:fms/presentation/widgets/main_button.dart';
import 'package:fms/presentation/widgets/truck_details_row.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import 'package:fms/utilis/dialogs/message_dialog.dart';

import 'custom_selected_tuck.dart';
import 'custom_truck_login_form.dart';

class CustomTruckLoginFormBody extends StatefulWidget {
  const CustomTruckLoginFormBody({super.key});

  @override
  State<CustomTruckLoginFormBody> createState() =>
      _CustomTruckLoginFormBodyState();
}

class _CustomTruckLoginFormBodyState extends State<CustomTruckLoginFormBody> {
  String? selectedTruck;
  final _formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    _initData();
  }

  Future<void> _initData() async {
    await TruckCubit.get(context).getTruckCollection();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TruckCubit, TruckStates>(
      listener: (context, state) {
        if (state is GetTruckCollectionLoading) {
          loadingAlertDialog(context);
        }
        if (state is GetTruckCollectionFail) {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }
          if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
            showMessageDialog(
                context: context,
                isSucceeded: false,
                message: state.message,
                onPressedOk: () {
                  logOut(context, true);
                });
          } else {
            showMessageDialog(
              context: context,
              isSucceeded: false,
              message: state.message,
            );
          }
        }
        if (state is GetTruckCollectionSuccess) {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }
        }
        if (state is InstallTruckLoading) {
          loadingAlertDialog(context);
        }
        if (state is InstallTruckSuccess) {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => UserLoginScreen(
                  isAdmin: false,
                ),
              ));
        }
        if (state is InstallTruckFail) {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }
          if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
            showMessageDialog(
                context: context,
                isSucceeded: false,
                message: state.message,
                onPressedOk: () {
                  logOut(context, true);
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
        final truckCubit = context.read<TruckCubit>();
        return Column(
          children: [
            CustomTruckLoginForm(
              formKey: _formKey,
              phoneNumberController: truckCubit.phoneNumberController,
              errorMessage: truckCubit.errorMessage,
            ),
            AnimatedSwitcher(
              duration: Duration(milliseconds: 500),
              transitionBuilder: (child, animation) =>
                  FadeTransition(opacity: animation, child: child),
              child: truckCubit.currentTruck != null
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 20.h),
                        Text(
                          'تفاصيل الشاحنة المختارة:',
                          style: TextStyles.font24Medium(
                            context,
                          ).copyWith(color: AppColors.primaryDark),
                        ),
                        SizedBox(height: 10.h),
                        CustomSelectedTuck(
                          selectedTruck: truckCubit.currentTruck!,
                        ),
                        SizedBox(height: 80.h),
                        MainButton(
                          title: "تسجيل",
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              truckCubit.installTruck();
                            }
                          },
                        ),
                      ],
                    )
                  : Center(child: PlaceHolder()),
            ),
          ],
        );
      },
    );
  }
}
