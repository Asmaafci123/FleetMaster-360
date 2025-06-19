import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/presentation/screens/home/home_screen.dart';
import 'package:fms/presentation/screens/splsh/splash-screen.dart';
import 'package:fms/presentation/screens/take5/widgets/headline.dart';
import 'package:fms/presentation/screens/take5/widgets/question.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/thems/app_colors.dart';
import '../../../logic/take5/take5_cubit.dart';
import '../../../logic/take5/take5_state.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../helper.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/main_button.dart';
import '../fuel/fuel_screen.dart';
import '../notification/notification_screen.dart';

class Take5Step2Screen extends StatefulWidget {
  static const routeName = 'Take5Step2Screen';
  const Take5Step2Screen({super.key});

  @override
  State<Take5Step2Screen> createState() => _Take5Step2ScreenState();
}

class _Take5Step2ScreenState extends State<Take5Step2Screen> {
  bool isChecked = false;

  @override
  void initState()
  {
    super.initState();
    List answers=List.filled(AppConstants.take5dataModel!.stepTwo!.length, null);
    Take5Cubit.get(context).initialStep2Answers(answers);
  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<Take5Cubit, Take5States>(
      listener: (context, state) {
        if(state is SaveStep2FalseIdsLoading)
          {
            loadingAlertDialog(context);
          }
        if(state is SaveStep2FalseIdsFail)
          {
            Navigator.pop(context);
            if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
              showMessageDialog(
                  context: context,
                  isSucceeded: false,
                  message: state.message,
                  onPressedOk: () {
                    logOut(context,false);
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
        if(state is SaveStep2FalseIdsSuccess)
          {
            Navigator.pop(context);
            Take5Cubit.get(context).sendTake5Data();
          }
        if(state is SendTake5DataSuccess)
          {
            if(state.screen=="SplashWidget")
            {
              Navigator.of(context).pushReplacement(
                PageRouteBuilder(
                  transitionDuration: Duration(milliseconds: 500),
                  pageBuilder: (_, __, ___) => SplashWidget(),
                  transitionsBuilder: (_, animation, __, child) {
                    return SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 1), // يبدأ من الأسفل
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
            }
            else if(state.screen=="FuelScreen")
            {
              Navigator.of(context).pushReplacement(
                PageRouteBuilder(
                  transitionDuration: Duration(milliseconds: 500),
                  pageBuilder: (_, __, ___) => FuelScreen(),
                  transitionsBuilder: (_, animation, __, child) {
                    return SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 1), // يبدأ من الأسفل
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
            }
            else
            {
                Navigator.of(context).pushReplacement(
                  PageRouteBuilder(
                    transitionDuration: Duration(milliseconds: 500),
                    pageBuilder: (_, __, ___) => TripsScreen(),
                    transitionsBuilder: (_, animation, __, child) {
                      return SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0, 1), // يبدأ من الأسفل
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
              }
        }
      },
      builder: (context, state) {
        var cubit=Take5Cubit.get(context);
        return  WillPopScope(
          onWillPop: () async => false,
          child: Scaffold(
              backgroundColor: Colors.white,
              appBar: CustomAppBar(
                  title: "استعدادات ما بعد العمل",
                  onMenuPressed: () {},
                  onNotificationPressed: () {
                    Navigator.of(context).pushReplacementNamed(NotificationScreen.routeName);
                  }),
              body: Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),
                  child: FormBuilder(
                    //     key: _formKey,
                    autovalidateMode: AutovalidateMode.disabled,
                    child: Column(children: [
                      Headline(
                        icon: "✅",
                        title: "answer these questions".tr(),
                      ),
                      SizedBox(
                        height: 10.h,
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
                          SizedBox(
                            width: 38.w,
                          ),
                          Text("لا",
                              style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                  fontFamily: "Almarai")),
                          SizedBox(
                            width: 20.w,
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      SizedBox(
                        height: 400.h,
                        child: Scrollbar(
                          thickness: 6,
                          radius: Radius.circular(10.r),
                          thumbVisibility: true,
                          child: ListView.separated(
                            itemCount:
                                AppConstants.take5dataModel?.stepTwo?.length ?? 0,
                            separatorBuilder: (context, index) =>
                                SizedBox(height: 5.h),
                            itemBuilder: (context, index) => Question(
                              index: index,
                              category: 1,
                              question:
                                  AppConstants.take5dataModel?.stepTwo?[index],
                              answers:Take5Cubit.get(context).step2Answer[index],
                            ),
                          ),
                        ),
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
                                  content: Text("يجب الإجابة على جميع الأسئلة أولًا",style: TextStyle(
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                      fontFamily: "Almarai"),),
                                  backgroundColor: AppColors.redColor,
                                ),
                              );
                              return;
                            }
                            showDialog(
                              context: context,
                              barrierDismissible: true,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: Center(
                                    child: Text('تأكيد الفحص',
                                        style: TextStyle(
                                            fontSize: 18.sp,
                                            fontWeight:
                                            FontWeight.w600,
                                            color:
                                            AppColors.mainColor,
                                            fontFamily: "Almarai")),
                                  ),
                                  content: Container(
                                    width: 250.w,
                                    constraints: BoxConstraints(
                                      maxHeight: MediaQuery.of(
                                          context)
                                          .size
                                          .height *
                                          0.6,
                                    ),
                                    child: ListView.separated(
                                        shrinkWrap: true,
                                        itemBuilder:
                                            (context, index) {
                                          return Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment
                                                .start,
                                            mainAxisSize:
                                            MainAxisSize.min,
                                            children: [
                                              Row(
                                                crossAxisAlignment:
                                                CrossAxisAlignment
                                                    .start,
                                                children: [
                                                  Text(
                                                      "${index + 1} .",
                                                      style: TextStyle(
                                                          fontSize:
                                                          18.sp,
                                                          fontWeight:
                                                          FontWeight
                                                              .w800,
                                                          color: Colors
                                                              .black,
                                                          fontFamily:
                                                          "Almarai")),
                                                  Expanded(
                                                    child: Text(
                                                        cubit.falseQuestionsStep2[index].questionName??"",
                                                        style: TextStyle(
                                                            fontSize:
                                                            16.sp,
                                                            fontWeight:
                                                            FontWeight
                                                                .w400,
                                                            color: Colors
                                                                .black,
                                                            fontFamily:
                                                            "Almarai")),
                                                  ),
                                                ],
                                              ),
                                              Text(
                                                  'الإجابة: ${isChecked ? 'نعم' : 'لا'}',
                                                  style: TextStyle(
                                                      fontSize: 16.sp,
                                                      fontWeight:
                                                      FontWeight
                                                          .w400,
                                                      color: AppColors
                                                          .redColor,
                                                      fontFamily:
                                                      "Almarai")),
                                            ],
                                          );
                                        },
                                        separatorBuilder:
                                            (context, index) =>
                                            SizedBox(
                                              height: 5,
                                            ),
                                        itemCount:cubit.falseQuestionsStep2.length),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context)
                                            .pop(); // إغلاق الـ dialog
                                      },
                                      child: Text('إلغاء',
                                          style: TextStyle(
                                              fontSize: 18.sp,
                                              fontWeight:
                                              FontWeight.w400,
                                              color:
                                              AppColors.redColor,
                                              fontFamily: "Almarai")),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        setState(() {
                                          cubit.saveStep2FalseIds();
                                        });
                                        Navigator.of(context)
                                            .pop(); // إغلاق الـ dialog
                                      },
                                      child: Text('تأكيد',
                                          style: TextStyle(
                                              fontSize: 18.sp,
                                              fontWeight:
                                              FontWeight.w400,
                                              color:
                                              AppColors.mainColor,
                                              fontFamily: "Almarai")),
                                    ),
                                  ],
                                );
                              },
                            );
                          })
                    ]),
                  ))),
        );
      },
    );
  }
}
