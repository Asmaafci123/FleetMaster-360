import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_cubit.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_states.dart';
import 'package:fms/logic/take5/take5_cubit.dart';
import 'package:fms/logic/take5/take5_state.dart';
import 'package:fms/presentation/helper.dart';
import 'package:fms/presentation/listeners/conver_trip_listener.dart';
import 'package:fms/presentation/screens/take5/step2/take5_step2.dart';
import 'package:fms/presentation/screens/take5/unloading/widgets/custom_quantity_text_field.dart';
import 'package:fms/presentation/screens/take5/widgets/custom_timer.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import 'package:fms/utilis/dialogs/message_dialog.dart';
import 'package:lottie/lottie.dart';
import 'custom_end_operation.dart';

class LoadingViewBody extends StatefulWidget {
  const LoadingViewBody({super.key});

  @override
  State<LoadingViewBody> createState() => _LoadingViewBodyState();
}

class _LoadingViewBodyState extends State<LoadingViewBody> {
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
      if (Navigator.canPop(context)) Navigator.pop(context);
    }
  }

  bool _calledOnce = false;
  @override
  void initState() {
    super.initState();
    final cubit = Take5Cubit.get(context);
    if (AppConstants.loadingUnLoadingDateTime != null) {
      cubit.restoreTake5Timer();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ConfirmConvertTripCubit, ConfirmConvertTripStates>(
      listener: confirmConvertTripListener,
      builder: (context, state) {
        return BlocConsumer<Take5Cubit, Take5States>(
          listener: (context, state) {
            if (state is SaveTake5StartOperationLoading ||
                state is SaveTake5EndOperationLoading ||
                state is SendTake5DataLoading) {
              showLoadingDialog(context);
            }

            if (state is OnAmountEnteredSuccess) {}

            if (state is SaveTake5StartOperationSuccess) {
              hideLoadingDialog(context);
              Take5Cubit.get(context).sendTake5Data(stage: 2);
            }

            if (state is SaveTake5EndOperationSuccess) {
              hideLoadingDialog(context);
              Take5Cubit.get(context).sendTake5Data(stage: 3);
            }

            if (state is SendTake5DataFail) {
              hideLoadingDialog(context);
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
                  //onPressedOk: () => Navigator.pop(context),
                );
              }
            }
            if (state is SendTake5DataSuccess) {
              hideLoadingDialog(context);
              // bool? isConverted = true;
              bool? isConverted=state.sendTake5ResponseModel?.data?.isConverted;
              if (isConverted == true && !_calledOnce) {
                _calledOnce = true;
                ConfirmConvertTripCubit.get(context).confirmConvertTrip();
              } else {
                Navigator.of(context)
                    .pushReplacementNamed(Take5Step2Screen.routeName);
              }
            }

            if (state is SendTake5DataStage2Success) {

              hideLoadingDialog(context);
              // bool? isConverted = true;
              bool? isConverted=state.sendTake5ResponseModel?.data?.isConverted;
              if (isConverted == true && !_calledOnce) {
                _calledOnce = true;
                ConfirmConvertTripCubit.get(context).confirmConvertTrip();
              } else {
                Take5Cubit.get(context).startTake5Operation();
              }

            }
            if (state is StartTake5OperationSuccess) {
              hideLoadingDialog(context);
            }
            if (state is ChangeReturnQtyFlagSuccess) {}
          },
          builder: (context, state) {
            var cubit = Take5Cubit.get(context);
            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (AppConstants.loadingUnLoadingDateTime == null) ...[
                      Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 16.0.h),
                            child: Text(
                              'أدخل كمية المادة واضغط "بدء التحميل" للمتابعة.',
                              style: TextStyles.font18Medium(
                                context,
                              ).copyWith(color: AppColors.textPrimary),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          CustomQuantityTextField(
                            receivedQtyController: cubit.receivedQtyController,
                            amountErrorText: cubit.amountErrorText,
                            onChanged: (String value) {
                              cubit.onAmountEntered(value);
                            },
                          ),
                          SizedBox(height: 20.h),
                        ],
                      )
                    ],
                    if (cubit.showDetails) ...[
                      if (AppConstants.loadingUnLoadingDateTime != null) ...[
                        SizedBox(height: 10.h),
                        CustomTimer(
                            elapsedTimeOperation:
                            cubit.elapsedTimeLoadingUnLoading),
                        AppConstants.currentSubTrip?.tripType != 3
                            ? Column(
                          children: [
                            SizedBox(height: 20.h),
                            Lottie.asset('assets/animations/loading.json',
                                height: 250),
                            SizedBox(height: 20.h),
                          ],
                        )
                            : SizedBox(),
                        SizedBox(height: 20.h),
                        CustomEndOperation(
                          confirmQuantity: cubit.receivedQtyController,
                          amountErrorText: cubit.amountErrorText,
                          onPressedYes: () {
                            Navigator.pop(context);
                            cubit.saveTake5EndOperation();
                          },
                          onChanged: (String value) {
                            cubit.onAmountEntered(value);
                          },
                        ),
                      ],
                      (!cubit.isUnloading &&
                          AppConstants.loadingUnLoadingDateTime == null &&
                          !(state is SaveTake5StartOperationLoading ||
                              state is SendTake5DataLoading))
                          ? ElevatedButton(
                        onPressed: () {
                          cubit.saveTake5StartOperation();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryColor,
                          padding: EdgeInsets.symmetric(
                              horizontal: 20.w, vertical: 12.h),
                        ),
                        child: Text(
                          "بدء التحميل",
                          style: TextStyles.font20Medium(
                            context,
                          ).copyWith(color: Colors.white),
                        ),
                      )
                          : SizedBox(),
                    ],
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
