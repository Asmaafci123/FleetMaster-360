import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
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
import 'package:fms/presentation/screens/fuel/fuel_screen.dart';
import 'package:fms/presentation/screens/home/home_screen.dart';
import 'package:fms/presentation/screens/splsh/splash-screen.dart';
import 'package:fms/presentation/screens/take5/widgets/confirm_dialog.dart';
import 'package:fms/presentation/screens/take5/widgets/custom_yes_no_widget.dart';
import 'package:fms/presentation/screens/take5/widgets/headline.dart';
import 'package:fms/presentation/screens/take5/widgets/question.dart';
import 'package:fms/presentation/widgets/main_button.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import 'package:fms/utilis/dialogs/message_dialog.dart';

class Step2ViewBody extends StatefulWidget {
  const Step2ViewBody({super.key});

  @override
  State<Step2ViewBody> createState() => _Step2ViewBodyState();
}

class _Step2ViewBodyState extends State<Step2ViewBody> {
  @override
  void initState() {
    super.initState();
    List answers =
        List.filled(AppConstants.take5dataModel!.stepTwo!.length, null);
    Take5Cubit.get(context).initialStep2Answers(answers);
  }
  bool _calledOnce = false;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
          padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),
          child: FormBuilder(
            //     key: _formKey,
            autovalidateMode: AutovalidateMode.disabled,
            child: Column(children: [
              Headline(
                icon: Icons.check,
                title: "answer these questions".tr(),
              ),
              SizedBox(
                height: 10.h,
              ),
              const CustomYesNoWidget(),
              SizedBox(
                height: 10.h,
              ),
              BlocConsumer<ConfirmConvertTripCubit, ConfirmConvertTripStates>(
                listener: confirmConvertTripListener,
                builder: (context, state) {
                  return BlocConsumer<Take5Cubit, Take5States>(
                    listener: (context, state) {
                      if (state is SaveStep2FalseIdsLoading) {
                        loadingAlertDialog(context);
                      }
                      if (state is SaveStep2FalseIdsFail) {
                        if (Navigator.canPop(context)) {
                          Navigator.pop(context);
                        }
                        if (state.message ==
                            AppStrings.sessionHasBeenExpired.tr()) {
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
                      if (state is SaveStep2FalseIdsSuccess) {
                        Take5Cubit.get(context).sendTake5Data(stage: 4);
                      }
                      if (state is SendTake5DataLoading) {
                        loadingAlertDialog(context);
                      }
                      if (state is SendTake5DataFail) {
                        if (Navigator.canPop(context)) {
                          Navigator.pop(context);
                        }
                        if (state.message ==
                            AppStrings.sessionHasBeenExpired.tr()) {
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
                          if (state.screen == "SplashWidget") {
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              Navigator.of(context).pushReplacement(
                                PageRouteBuilder(
                                  transitionDuration: Duration(
                                      milliseconds: 500),
                                  pageBuilder: (_, __, ___) => SplashWidget(),
                                  transitionsBuilder: (_, animation, __,
                                      child) {
                                    return SlideTransition(
                                      position: Tween<Offset>(
                                        begin:
                                        const Offset(0, 1), // يبدأ من الأسفل
                                        end: Offset.zero,
                                      ).animate(CurvedAnimation(
                                        parent: animation,
                                        curve: Curves.easeOut,
                                      )),
                                      child: child,
                                    );
                                  },
                                ),
                              );
                            });
                          } else if (state.screen == "FuelScreen") {
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              Navigator.of(context).pushReplacement(
                                PageRouteBuilder(
                                  transitionDuration: Duration(
                                      milliseconds: 500),
                                  pageBuilder: (_, __, ___) => FuelScreen(),
                                  transitionsBuilder: (_, animation, __,
                                      child) {
                                    return SlideTransition(
                                      position: Tween<Offset>(
                                        begin:
                                        const Offset(0, 1), // يبدأ من الأسفل
                                        end: Offset.zero,
                                      ).animate(CurvedAnimation(
                                        parent: animation,
                                        curve: Curves.easeOut,
                                      )),
                                      child: child,
                                    );
                                  },
                                ),
                              );
                            });
                          } else {
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              Navigator.of(context).pushReplacement(
                                PageRouteBuilder(
                                  transitionDuration: Duration(
                                      milliseconds: 500),
                                  pageBuilder: (_, __, ___) => TripsScreen(),
                                  transitionsBuilder: (_, animation, __,
                                      child) {
                                    return SlideTransition(
                                      position: Tween<Offset>(
                                        begin:
                                        const Offset(0, 1), // يبدأ من الأسفل
                                        end: Offset.zero,
                                      ).animate(CurvedAnimation(
                                        parent: animation,
                                        curve: Curves.easeOut,
                                      )),
                                      child: child,
                                    );
                                  },
                                ),
                              );
                            });
                          }
                        }
                      }
                    },
                    builder: (context, state) {
                      return SizedBox(
                        height: 400.h,
                        child: Scrollbar(
                          thickness: 6,
                          radius: Radius.circular(10.r),
                          thumbVisibility: true,
                          child: ListView.separated(
                            itemCount:
                                AppConstants.take5dataModel?.stepTwo?.length ??
                                    0,
                            separatorBuilder: (context, index) =>
                                SizedBox(height: 5.h),
                            itemBuilder: (context, index) => Question(
                              index: index,
                              category: 1,
                              question:
                                  AppConstants.take5dataModel?.stepTwo?[index],
                              answers:
                                  Take5Cubit.get(context).step2Answer[index],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
              Spacer(),
              MainButton(
                title: "التالي",
                onPressed: () {
                  final cubit = Take5Cubit.get(context);
                  final allAnswered = cubit.step2Answer.length ==
                          (AppConstants.take5dataModel?.stepTwo?.length ?? 0) &&
                      !cubit.step2Answer.contains(null);

                  if (!allAnswered) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "يجب الإجابة على جميع الأسئلة أولًا",
                          style: TextStyles.font20Medium(context).copyWith(
                            color: Colors.white,
                          ),
                        ),
                        backgroundColor: AppColors.redColor,
                      ),
                    );
                    return;
                  }
                  showDialog(
                    context: context,
                    barrierDismissible: true,
                    builder: (BuildContext context) {
                      return ConfirmDialog(
                        falseQuestions: cubit.falseQuestionsStep2,
                        onPressed: () {
                          setState(() {
                            cubit.saveStep2FalseIds();
                          });
                          Navigator.of(context).pop();
                        },
                      );
                    },
                  );
                },
              )
            ]),
          )),
    );
  }
}
