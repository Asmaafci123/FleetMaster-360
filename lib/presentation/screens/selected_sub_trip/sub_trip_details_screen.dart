import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/logic/home/home_cubit.dart';
import 'package:fms/logic/home/home_states.dart';
import 'package:fms/presentation/screens/home/home_screen.dart';
import 'package:fms/presentation/screens/plant_maintenance_screen/plant_maintenance_screen.dart';
import 'package:fms/presentation/screens/selected_sub_trip/widgets/location.dart';
import 'package:fms/presentation/screens/selected_sub_trip/widgets/trip_info.dart';
import 'package:fms/presentation/widgets/main_button.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/thems/app_colors.dart';
import '../../../injection_container.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../helper.dart';
import '../../widgets/custom_app_bar.dart';
import '../fuel/fuel_screen.dart';
import '../precheck_tools/precheck_tools_screen.dart';
import '../waiting_plant/waiting_plant_screen.dart';

class TripDetailsPage extends StatefulWidget {
  final int tripId;
  static const routeName = 'TripDetailsPage';
  const TripDetailsPage({super.key, required this.tripId});

  @override
  State<TripDetailsPage> createState() => _TripDetailsPageState();
}

class _TripDetailsPageState extends State<TripDetailsPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<HomeCubit>()..getSubTripDetails(widget.tripId),
      child: BlocConsumer<HomeCubit, HomeStates>(
        listener: (context, state) {
          if (state is GetSubTripDetailsFail) {
            if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
              showMessageDialog(
                  context: context,
                  isSucceeded: false,
                  message: state.message,
                  onPressedOk: () {
                    // logOut(context);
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
          if (state is StartSubTripLoading) {
            loadingAlertDialog(context);
          }
          if (state is StartSubTripSuccess) {
           Navigator.pop(context);
            if (HomeCubit.get(context).medicalStatus == false) {
              final cubit = HomeCubit.get(context);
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
                                                      : AppColors
                                                      .redColor)
                                                      : Colors
                                                      .grey,
                                                  fillColor:
                                                  MaterialStateProperty
                                                      .resolveWith<
                                                      Color>(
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
                                                            .answerValue??false,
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
                                                      : AppColors
                                                      .redColor)
                                                      : Colors
                                                      .grey,
                                                  fillColor:
                                                  MaterialStateProperty
                                                      .resolveWith<
                                                      Color>(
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
                                                            .answerValue??false,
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
              final routeName = state.screen;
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
          if(state is PostHealthResultLoading)
            {
              loadingAlertDialog(context);
            }
          if(state is PostHealthResultSuccess)
          {
            Navigator.pop(context);
            Navigator.pop(context);
            if( HomeCubit.get(context).healthFalseQuestionsID.isNotEmpty)
              {
                showMessageDialog(
                  context: context,
                  isSucceeded: false,
                  message: AppStrings.healthFail.tr(),
                  onPressedOk: () => Navigator.pop(context),
                );
              }
            else{
              if(state.screen!=null){
                if(state.screen!.isNotEmpty) {
                  Navigator.pushReplacementNamed(context, state.screen!);
                }
              }
            }
          }
          if (state is ChangeHealthAnswerValueSuccess) {}
        },
        builder: (context, state) {
          var _cubit = HomeCubit.get(context);
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: CustomAppBar(
                title: "تفاصيل الرحلة",
                onMenuPressed: () {},
                onNotificationPressed: () {}),
            body: (state is GetSubTripDetailsLoading ||
                    _cubit.subTripModel == null)
                ? Scaffold(
                    backgroundColor: Color(0xFFF9F9F9),
                    body: Center(
                      child: CircularProgressIndicator(
                        color: AppColors.mainColor,
                      ),
                    ),
                  )
                : Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TripInfoWidget(subTripModel: _cubit.subTripModel!),
                        Flexible(flex: 1, child: SizedBox(height: 5.h)),
                        Text(
                            'الوجهات (${_cubit.subTripModel?.toLocations?.length})',
                            style: TextStyle(
                                fontSize: 22.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.mainColor,
                                fontFamily: "Almarai")),
                        SizedBox(height: 5.h),
                        Flexible(
                          flex: 13,
                          child: Scrollbar(
                            thumbVisibility: true, // يظهر دائمًا
                            thickness: 6, // سمك المؤشر
                            radius: Radius.circular(12.r),
                            child: ListView.builder(
                                physics: BouncingScrollPhysics(),
                                shrinkWrap: true,
                                itemCount:
                                    _cubit.subTripModel?.toLocations?.length,
                                itemBuilder: (context, index) {
                                  return LocationWidget(
                                      location: _cubit
                                          .subTripModel!.toLocations![index]);
                                }),
                          ),
                        ),
                        Spacer(),
                        MainButton(
                          title: _cubit.subTripModel?.status ==
                                  AppStrings.pendingStatus.tr()
                              ? "ابدا الرحلة"
                              : "تابع تنفيذ الرحلة",
                          onPressed: () {
                            _cubit.startSubTrip();
                         // Navigator.pushNamed(context, PlantMaintenanceScreen.routeName);
                          },
                        )
                      ],
                    ),
                  ),
          );
        },
      ),
    );
  }
}
