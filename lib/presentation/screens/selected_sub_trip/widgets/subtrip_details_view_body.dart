import 'dart:developer';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/%20navigation/route_observer.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/data/data_sources/local_data_source.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_cubit.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_states.dart';
import 'package:fms/logic/home/home_cubit.dart';
import 'package:fms/logic/home/home_states.dart';
import 'package:fms/presentation/helper.dart';
import 'package:fms/presentation/listeners/conver_trip_listener.dart';
import 'package:fms/presentation/screens/selected_sub_trip/widgets/trip_info.dart';
import 'package:fms/presentation/widgets/expiration_token_dialog.dart';
import 'package:fms/presentation/widgets/main_button.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import 'package:fms/utilis/dialogs/message_dialog.dart';
import 'package:shimmer/shimmer.dart';
import 'from_to_jobsites.dart';

class SubTripDetailsViewBody extends StatefulWidget {
  final int tripId;

  const SubTripDetailsViewBody({super.key, required this.tripId});

  @override
  State<SubTripDetailsViewBody> createState() => _SubTripDetailsViewBodyState();
}

class _SubTripDetailsViewBodyState extends State<SubTripDetailsViewBody> with RouteAware{
  bool _calledOnce = false;
  bind() async {
    await context.read<HomeCubit>().getSubTripDetails(widget.tripId);
  }
  bool _isFirstTime = true;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)! as PageRoute);

    if (_isFirstTime) {
      _isFirstTime = false;
      bind(); // ناد bind أول مرة بس
    }
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didPopNext() {
    print("📥 رجعنا من الشاشة التانية، بنعمل Reload");
    bind();
  }


  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeStates>(
      listener: (context, state) async {
        if (state is StartSubTripLoading) {
          loadingAlertDialog(context);
        }
        if (state is StartSubTripSuccess) {
          Navigator.pop(context);
          final isConverted = state.getSubTripStartResponse?.data.isConverted;
          // bool isConverted =true;
          if (isConverted == true && !_calledOnce) {
            _calledOnce = true;
            ConfirmConvertTripCubit.get(context).confirmConvertTrip();
          } else {
            if (HomeCubit.get(context).medicalStatus == false) {
              showDialog(
                context: context,
                barrierDismissible: true,
                builder: (dialogContext) {
                  return BlocProvider.value(
                      value: HomeCubit.get(context),
                      child: BlocBuilder<HomeCubit, HomeStates>(
                        builder: (context, state) {
                          final cubit = HomeCubit.get(context);
                          return AlertDialog(
                            backgroundColor: Colors.white,
                            title: Center(
                              child: Text(
                                "استبيان الحالة الصحية",
                                style: TextStyles.font20Bold(context)
                                    .copyWith(color: AppColors.primaryDark),
                              ),
                            ),
                            content: SizedBox(
                              width: double.maxFinite,
                              child: Column(
                                mainAxisSize:
                                    MainAxisSize.min, // يمنع التمدد الزائد
                                children: [
                                  SizedBox(
                                    height: 20.h,
                                  ),
                                  Row(
                                    children: [
                                      Spacer(),
                                      Text(
                                        "نعم",
                                        style: TextStyles.font20Bold(context)
                                            .copyWith(
                                                color: AppColors.redColor),
                                      ),
                                      SizedBox(width: 28.w),
                                      Text(
                                        "لا",
                                        style: TextStyles.font20Bold(context)
                                            .copyWith(color: Colors.green),
                                      ),
                                      SizedBox(width: 18.w),
                                    ],
                                  ),
                                  SizedBox(height: 10.h),
                                  (cubit.healthQuestions?.isEmpty ?? true)
                                      ? Text(
                                          "لا توجد أسئلة حالياً",
                                          style:
                                              TextStyles.font18Medium(context)
                                                  .copyWith(
                                                      color:
                                                          AppColors.redColor),
                                        )
                                      : ListView.separated(
                                          shrinkWrap: true,
                                          physics:
                                              NeverScrollableScrollPhysics(),
                                          separatorBuilder: (context, index) =>
                                              SizedBox(height: 12.h),
                                          itemCount:
                                              cubit.healthQuestions?.length ??
                                                  0,
                                          itemBuilder: (context, index) {
                                            return Row(
                                              children: [
                                                Expanded(
                                                  flex: 15,
                                                  child: Text(
                                                    "${index + 1} . ${cubit.healthQuestions![index].questionName} ",
                                                    style: TextStyles
                                                            .font18Medium(
                                                                context)
                                                        .copyWith(
                                                            color: AppColors
                                                                .primaryColor),
                                                    maxLines: 8,
                                                  ),
                                                ),
                                                Spacer(),
                                                Checkbox(
                                                  checkColor: cubit
                                                                  .answersHealth[
                                                              index] ==
                                                          cubit
                                                              .healthQuestions![
                                                                  index]
                                                              .questionNAnswers![
                                                                  0]
                                                              .answerValue
                                                      ? (cubit
                                                                  .healthQuestions![
                                                                      index]
                                                                  .questionNAnswers![
                                                                      0]
                                                                  .answerValue ==
                                                              true
                                                          ? Colors.green
                                                          : AppColors.redColor)
                                                      : Colors.grey,
                                                  fillColor:
                                                      MaterialStateProperty
                                                          .resolveWith<Color>(
                                                    (states) {
                                                      return Colors
                                                          .white; // اللون الداخلي دائماً أبيض
                                                    },
                                                  ),
                                                  side: MaterialStateBorderSide
                                                      .resolveWith(
                                                    (states) {
                                                      bool isSelected = cubit
                                                                  .answersHealth[
                                                              index] ==
                                                          cubit
                                                              .healthQuestions![
                                                                  index]
                                                              .questionNAnswers![
                                                                  0]
                                                              .answerValue;

                                                      Color sideColor = cubit
                                                                  .healthQuestions![
                                                                      index]
                                                                  .questionNAnswers![
                                                                      0]
                                                                  .answerValue ==
                                                              true
                                                          ? Colors.green
                                                          : AppColors.redColor;

                                                      return BorderSide(
                                                        color: isSelected
                                                            ? sideColor
                                                            : Colors.grey,
                                                        width: isSelected
                                                            ? 2.0
                                                            : 1.0,
                                                      );
                                                    },
                                                  ),
                                                  value: cubit.answersHealth[
                                                          index] ==
                                                      cubit
                                                          .healthQuestions![
                                                              index]
                                                          .questionNAnswers![0]
                                                          .answerValue,
                                                  onChanged: (value) {
                                                    cubit.changeHealthAnswerValue(
                                                        cubit
                                                                .healthQuestions![
                                                                    index]
                                                                .questionNAnswers![
                                                                    0]
                                                                .answerValue ??
                                                            false,
                                                        index,
                                                        cubit
                                                                .healthQuestions![
                                                                    index]
                                                                .questionId ??
                                                            0);
                                                  },
                                                ),
                                                // SizedBox(width: 10.w),
                                                Checkbox(
                                                  checkColor: cubit
                                                                  .answersHealth[
                                                              index] ==
                                                          cubit
                                                              .healthQuestions![
                                                                  index]
                                                              .questionNAnswers![
                                                                  1]
                                                              .answerValue
                                                      ? (cubit
                                                                  .healthQuestions![
                                                                      index]
                                                                  .questionNAnswers![
                                                                      1]
                                                                  .answerValue ==
                                                              true
                                                          ? Colors.green
                                                          : AppColors.redColor)
                                                      : Colors.grey,
                                                  fillColor:
                                                      MaterialStateProperty
                                                          .resolveWith<Color>(
                                                    (states) {
                                                      return Colors
                                                          .white; // اللون الداخلي دائماً أبيض
                                                    },
                                                  ),
                                                  side: MaterialStateBorderSide
                                                      .resolveWith(
                                                    (states) {
                                                      bool isSelected = cubit
                                                                  .answersHealth[
                                                              index] ==
                                                          cubit
                                                              .healthQuestions![
                                                                  index]
                                                              .questionNAnswers![
                                                                  1]
                                                              .answerValue;

                                                      Color sideColor = cubit
                                                                  .healthQuestions![
                                                                      index]
                                                                  .questionNAnswers![
                                                                      1]
                                                                  .answerValue ==
                                                              true
                                                          ? Colors.green
                                                          : AppColors.redColor;

                                                      return BorderSide(
                                                        color: isSelected
                                                            ? sideColor
                                                            : Colors.grey,
                                                        width: isSelected
                                                            ? 2.0
                                                            : 1.0,
                                                      );
                                                    },
                                                  ),
                                                  value: cubit.answersHealth[
                                                          index] ==
                                                      cubit
                                                          .healthQuestions![
                                                              index]
                                                          .questionNAnswers![1]
                                                          .answerValue,
                                                  onChanged: (value) {
                                                    cubit.changeHealthAnswerValue(
                                                        cubit
                                                                .healthQuestions![
                                                                    index]
                                                                .questionNAnswers![
                                                                    1]
                                                                .answerValue ??
                                                            false,
                                                        index,
                                                        cubit
                                                                .healthQuestions![
                                                                    index]
                                                                .questionId ??
                                                            1);
                                                  },
                                                ),
                                              ],
                                            );
                                          },
                                        ),
                                ],
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text(
                                  "إلغاء",
                                  style: TextStyles.font18Medium(context)
                                      .copyWith(color: Colors.black),
                                ),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  cubit.postHealthResult();
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      Colors.green, // تغيير لون الخلفية
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 24.w,
                                      vertical: 10.h), // تخصيص الحواف الداخلية
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                        12.r), // زوايا مستديرة
                                  ),
                                ),
                                child: Text(
                                  "تأكيد",
                                  style: TextStyles.font18Medium(context)
                                      .copyWith(color: Colors.white),
                                ),
                              ),
                            ],
                          );
                        },
                      ));
                },
              );
            } else {
              final routeName = state.getSubTripStartResponse?.data.screen;
              final localDataSource = LocalDataSourceImpl();
              AppConstants.take5dataModel =
                  localDataSource.getTake5MasterData();
              AppConstants.loadingUnLoadingDateTime =
                  await localDataSource.getLoadingUnLoadingStartTime();
              String? screen = localDataSource.getTake5Step();
              if (screen != null) {
                Navigator.of(context).pushNamedAndRemoveUntil(
                    screen, (Route<dynamic> route) => false);
              } else {
                if (routeName != null && validRoutes.contains(routeName)) {
                  Navigator.pushNamed(
                    context,
                    routeName,
                  );
                } else {
                  showMessageDialog(
                    context: context,
                    isSucceeded: false,
                    message: 'وجهة غير صالحة: $routeName',
                  );
                }
              }
            }
          }
        }
        if (state is StartSubTripFail) {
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
              //onPressedOk: () => Navigator.pop(context),
            );
          }
        }
        if (state is GetSubTripDetailsSuccess) {
          final isConverted = HomeCubit.get(context).subTripModel?.isConverted;
          if (isConverted == true && !_calledOnce) {
            _calledOnce = true;
            ConfirmConvertTripCubit.get(context).confirmConvertTrip();
          }
        }
        if (state is GetSubTripDetailsFail) {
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
              //onPressedOk: () => Navigator.pop(context),
            );
          }
        }
        if (state is PostHealthResultLoading) {
          loadingAlertDialog(context);
        }
        if (state is PostHealthResultSuccess) {
          Navigator.pop(context); // يغلق Dialog الانتظار
          Navigator.pop(context); // يغلق Dialog الأسئلة الصحية
          final _cubit = HomeCubit.get(context);
          if (_cubit.healthFalseQuestionsID.isNotEmpty) {
            showMessageDialog(
              context: context,
              isSucceeded: false,
              message: AppStrings.healthFail.tr(),
            );
          } else {
            // ✅ check isConverted & _calledOnce
            final isConverted =
                state.postToolsResultResponseModel?.data.isConverted;
            // bool isConverted = true;
            if (isConverted == true && !_calledOnce) {
              _calledOnce = true;
              ConfirmConvertTripCubit.get(context).confirmConvertTrip();
            } else {
              LocalDataSource localDataSource = LocalDataSourceImpl();
              String? screen = localDataSource.getTake5Step();
              if (screen != null) {
                Navigator.pushReplacementNamed(context, screen);
              }
              // ✅ continue to next screen if available
              final nextScreen = state.postToolsResultResponseModel?.data.route;
              if (nextScreen != null && nextScreen.isNotEmpty) {
                Navigator.pushReplacementNamed(context, nextScreen);
              }
            }
          }
        }
        if (state is ChangeHealthAnswerValueSuccess) {}
      },
      builder: (context, state) {
        return BlocConsumer<ConfirmConvertTripCubit, ConfirmConvertTripStates>(
          listener: confirmConvertTripListener,
          builder: (context, state) {
            return BlocBuilder<HomeCubit, HomeStates>(
              builder: (context, state) {
                if (state is GetSubTripDetailsLoading) {
                  return Center(
                    child: SizedBox(
                      child: Shimmer.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: AppColors.primaryBlue.withOpacity(0.5),
                        child: Container(
                          height: 300.h,
                          margin: EdgeInsets.symmetric(horizontal: 16.w),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.r),
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  );
                }
                if (state is GetSubTripDetailsSuccess ||
                    state is StartSubTripLoading ||
                    state is StartSubTripSuccess ||
                    state is StartSubTripFail ||
                    state is ChangeHealthAnswerValueSuccess ||
                    state is PostHealthResultSuccess) {
                  var _cubit = HomeCubit.get(context);
                  return SafeArea(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          vertical: 10.h, horizontal: 16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TripInfoWidget(subTripModel: _cubit.subTripModel!),
                          FromToJobSites(
                            subTripModel: _cubit.subTripModel,
                          ),
                          SizedBox(height: 10.h),
                          MainButton(
                            title: _cubit.subTripModel?.status ==
                                    AppStrings.pendingStatus.tr()
                                ? "ابدا الرحلة"
                                : "تابع تنفيذ الرحلة",
                            onPressed: () {
                              _cubit.startSubTrip();
                            },
                          ),
                          SizedBox(height: 10.h),
                        ],
                      ),
                    ),
                  );
                }
                return Center(
                  child: Text('لا توجد بيانات لعرضها',
                      style: TextStyles.font20Regular(
                        context,
                      )),
                );
              },
            );
          },
        );
      },
    );
  }
}
