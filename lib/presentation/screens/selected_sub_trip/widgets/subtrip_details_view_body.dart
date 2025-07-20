import 'dart:developer';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_cubit.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_states.dart';
import 'package:fms/logic/home/home_cubit.dart';
import 'package:fms/logic/home/home_states.dart';
import 'package:fms/presentation/helper.dart';
import 'package:fms/presentation/listeners/conver_trip_listener.dart';
import 'package:fms/presentation/screens/selected_sub_trip/widgets/trip_info.dart';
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

class _SubTripDetailsViewBodyState extends State<SubTripDetailsViewBody> {
  bool _calledOnce = false;
  bind() async {
    await context.read<HomeCubit>().getSubTripDetails(widget.tripId);
  }

  @override
  void initState() {
    super.initState();
    bind();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeStates>(
      listener: (context, state) {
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
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.mainColor,
                                  fontFamily: "Almarai",
                                ),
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
                                      Text("نعم",
                                          style: TextStyle(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black,
                                              fontFamily: "Almarai")),
                                      SizedBox(width: 28.w),
                                      Text("لا",
                                          style: TextStyle(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black,
                                              fontFamily: "Almarai")),
                                      SizedBox(width: 18.w),
                                    ],
                                  ),
                                  SizedBox(height: 10.h),
                                  (cubit.healthQuestions?.isEmpty ?? true)
                                      ? Text(
                                          "لا توجد أسئلة حالياً",
                                          style: TextStyle(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.grey,
                                            fontFamily: "Almarai",
                                          ),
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
                                                    style: TextStyle(
                                                      fontSize: 16.sp,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      color: Colors.black,
                                                      fontFamily: "Almarai",
                                                    ),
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
                                child: Text("إلغاء",
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black,
                                      fontFamily: "Almarai",
                                    )),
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
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                    fontFamily: "Almarai",
                                  ),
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
              if (routeName != null && validRoutes.contains(routeName)) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  routeName,
                  (Route<dynamic> route) => false,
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
              onPressedOk: () => Navigator.pop(context),
            );
          } else {
            // ✅ check isConverted & _calledOnce
             final isConverted =state.postToolsResultResponseModel?.data.isConverted;
           // bool isConverted = true;
            if (isConverted == true && !_calledOnce) {
              _calledOnce = true;
              ConfirmConvertTripCubit.get(context).confirmConvertTrip();
            } else {
              // ✅ continue to next screen if available
              final screen = state.postToolsResultResponseModel?.data.route;
              if (screen != null && screen.isNotEmpty) {
                Navigator.pushReplacementNamed(context, screen);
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
                if (state is GetSubTripDetailsFail) {
                  log(state.message ?? "errror");
                  return SizedBox(
                    height: 200.h,
                    child: Center(
                      child: Text('حدث خطأ أثناء تحميل البيانات',
                          style: TextStyles.font20Regular(
                            context,
                          )),
                    ),
                  );
                }
                if (state is GetSubTripDetailsSuccess|| state is StartSubTripLoading || state is StartSubTripSuccess ||state is StartSubTripFail || state is ChangeHealthAnswerValueSuccess) {
                  var _cubit = HomeCubit.get(context);
                  bool? isConverted = _cubit.subTripModel?.isConverted;
                 // bool? isConverted=true;
                  if (isConverted == true && !_calledOnce) {
                    _calledOnce = true;
                    ConfirmConvertTripCubit.get(context).confirmConvertTrip();
                  }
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
