import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_cubit.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_states.dart';
import 'package:fms/logic/take5/take5_cubit.dart';
import 'package:fms/logic/take5/take5_state.dart';
import 'package:fms/presentation/helper.dart';
import 'package:fms/presentation/listeners/conver_trip_listener.dart';
import 'package:fms/presentation/screens/take5/Step1/take5_step1.dart';
import 'package:fms/presentation/screens/take5/Step1/widgets/step1_questions.dart';
import 'package:fms/presentation/screens/take5/widgets/headline.dart';
import 'package:fms/presentation/widgets/expiration_token_dialog.dart';
import 'package:fms/utilis/dialogs/message_dialog.dart';

class Step1ViewBody extends StatefulWidget {
  const Step1ViewBody({super.key});

  @override
  State<Step1ViewBody> createState() => _Step1ViewBodyState();
}

class _Step1ViewBodyState extends State<Step1ViewBody> {
  @override
  void initState() {
    super.initState();
    _initData();
  }

  Future<void> _initData() async {
    await Take5Cubit.get(context).getTake5Data();
  }

  bool _calledOnce = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Headline(
          icon: Icons.visibility,
          title: "stop and look around jopSite".tr(),
        ),
        SizedBox(
          height: 5.h,
        ),
        Headline(
          icon: Icons.hourglass_empty,
          title: "think at your work".tr(),
        ),
        SizedBox(height: 10.h),
        Divider(
          indent: 100.w,
          endIndent: 100.w,
          color: AppColors.greyColor,
          thickness: 0.5,
        ),
        SizedBox(height: 10.h),
        BlocConsumer<ConfirmConvertTripCubit, ConfirmConvertTripStates>(
          listener: confirmConvertTripListener,
          builder: (context, state) {
            return BlocConsumer<Take5Cubit, Take5States>(
                listener: (context, state) {
              if (state is GetTake5DataFail) {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                }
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
                      onPressedOk: () => Navigator.pushNamed(
                            context,
                            Take5Step1Screen.routeName,
                          ));
                }
              }
              if (state is GetTake5DataSuccess) {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                }
                //  bool? isConverted=true;
                bool? isConverted =
                    state.getTake5ResponseModel?.data?.isConverted;
                if (isConverted == true && !_calledOnce) {
                  _calledOnce = true;
                  ConfirmConvertTripCubit.get(context).confirmConvertTrip();
                }
              }
              if (state is ChangeAnswerSuccess) {}
            }, builder: (context, state) {
              return  Step1Questions();
            });
          },
        )
      ],
    );
  }
}
