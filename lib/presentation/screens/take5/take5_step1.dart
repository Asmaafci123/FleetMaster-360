import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/presentation/screens/take5/widgets/headline.dart';
import 'package:fms/presentation/screens/take5/widgets/question.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/thems/app_colors.dart';
import '../../../injection_container.dart';
import '../../../logic/take5/take5_cubit.dart';
import '../../../logic/take5/take5_state.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../helper.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_drawer.dart';
import '../../widgets/main_button.dart';
import '../notification/notification_screen.dart';
import 'dangers_screen.dart';

class Take5Step1Screen extends StatefulWidget {
  static const routeName = 'Take5Step1Screen';
  const Take5Step1Screen({super.key});

  @override
  State<Take5Step1Screen> createState() => _Take5Step1ScreenState();
}

class _Take5Step1ScreenState extends State<Take5Step1Screen> {
  bool isChecked = false;

  @override
  void initState(){
    super.initState();
    _initData();
  }

  Future<void> _initData() async {
    await Take5Cubit.get(context).getTake5Data();
  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<Take5Cubit, Take5States>(
      listener: (context, state) {
        // if(state is GetTake5DataLoading)
        //   {
        //     loadingAlertDialog(context);
        //   }
        if (state is GetTake5DataFail) {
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
        // if(state is GetTake5DataSuccess)
        //   {
        //     Navigator.pop(context);
        //   }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          drawer: CustomDrawer(),
          appBar: CustomAppBar(
              title: "الفحص الأولي للموقع",
              onMenuPressed: () {
                Scaffold.of(context).openDrawer();
              },
              onNotificationPressed: () {
                Navigator.of(context).pushNamed(NotificationScreen.routeName);
              }),
          body: Padding(
            padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 15.w),
            child: Column(
              children: [
                Text(
                  '📌 خطوات هامة قبل فحص الموقع:',
                  style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w800,
                      color: Colors.black,
                      fontFamily: "Almarai"),
                ),
                SizedBox(height: 10.h),
                Headline(
                  icon: "👁️",
                  title: "stop and look around jopSite".tr(),
                ),
                SizedBox(
                  height: 5.h,
                ),
                Headline(
                  icon: "🤔",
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
                (state is GetTake5DataLoading ||
                        AppConstants.take5dataModel?.stepOne == null || Take5Cubit.get(context).step1Answer.isEmpty)
                    ? SizedBox(
                  height: 100.h,
                      child: Scaffold(
                          backgroundColor: Color(0xFFF9F9F9),
                          body: Center(
                            child: CircularProgressIndicator(
                              color: AppColors.mainColor,
                            ),
                          ),
                        ),
                    )
                    :
                FormBuilder(
                      //    key: _formKey,
                        autovalidateMode: AutovalidateMode.disabled,
                        child: Column(
                          children: [
                            Headline(
                              icon: "✅",
                              title: "answer these questions".tr(),
                            ),
                            Row(
                              children: [
                                Spacer(),
                                Text(
                                    AppConstants.take5dataModel?.stepOne?[0]
                                            .questionNAnswers?[0].answerName ??
                                        'نعم',
                                    style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black,
                                        fontFamily: "Almarai")),
                                SizedBox(
                                  width: 38.w,
                                ),
                                Text(
                                    AppConstants.take5dataModel?.stepOne?[0]
                                            .questionNAnswers?[1].answerName ??
                                        "لا",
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
                              height: 280.h,
                              child: Scrollbar(
                                thickness: 6,
                                radius: Radius.circular(10.r),
                                thumbVisibility: true,
                                child: ListView.separated(
                                  itemCount: AppConstants
                                          .take5dataModel?.stepOne?.length ??
                                      0,
                                  separatorBuilder: (context, index) =>
                                      SizedBox(height: 0.h),
                                  itemBuilder: (context, index) => Question(
                                    index: index,
                                    category: 0,
                                    question: AppConstants
                                        .take5dataModel?.stepOne?[index],
                                    answers: Take5Cubit.get(context).step1Answer[index],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            MainButton(
                                onPressed: () {
                                  final cubit = Take5Cubit.get(context);

                                  final allAnswered = cubit.step1Answer.length ==
                                      (AppConstants.take5dataModel?.stepOne?.length ?? 0) &&
                                      !cubit.step1Answer.contains(null);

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
                                                  fontWeight: FontWeight.w600,
                                                  color: AppColors.mainColor,
                                                  fontFamily: "Almarai")),
                                        ),
                                        content: Container(
                                          width: 250.w,
                                          constraints: BoxConstraints(
                                            maxHeight: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.6, // تحديد أقصى ارتفاع
                                          ),
                                          child: ListView.separated(
                                              shrinkWrap: true,
                                              itemBuilder: (context, index) {
                                                return Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text("${index + 1} .",
                                                            style: TextStyle(
                                                                fontSize: 18.sp,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w800,
                                                                color: Colors
                                                                    .black,
                                                                fontFamily:
                                                                    "Almarai")),
                                                        Expanded(
                                                          child: Text(
                                                              Take5Cubit.get(
                                                                          context)
                                                                      .falseQuestionsStep1[
                                                                          index]
                                                                      .questionName ??
                                                                  "",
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
                                                                FontWeight.w400,
                                                            color: AppColors
                                                                .redColor,
                                                            fontFamily:
                                                                "Almarai")),
                                                  ],
                                                );
                                              },
                                              separatorBuilder:
                                                  (context, index) => SizedBox(
                                                        height: 5,
                                                      ),
                                              itemCount: Take5Cubit.get(context)
                                                  .falseQuestionsStep1
                                                  .length),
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
                                                    fontWeight: FontWeight.w400,
                                                    color: AppColors.redColor,
                                                    fontFamily: "Almarai")),
                                          ),
                                          TextButton(
                                            onPressed: () {
                                              Navigator.of(context)
                                                  .pop(); // إغلاق الـ dialog
                                              Navigator.of(context)
                                                  .pushReplacement(
                                                PageRouteBuilder(
                                                  transitionDuration: Duration(
                                                      milliseconds: 500),
                                                  pageBuilder: (_, __, ___) =>
                                                      RiskSelectionScreen(),
                                                  transitionsBuilder: (_,
                                                      animation, __, child) {
                                                    return SlideTransition(
                                                      position: Tween<Offset>(
                                                        begin: const Offset(0,
                                                            1), // يبدأ من الأسفل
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
                                            },
                                            child: Text('تأكيد',
                                                style: TextStyle(
                                                    fontSize: 18.sp,
                                                    fontWeight: FontWeight.w400,
                                                    color: AppColors.mainColor,
                                                    fontFamily: "Almarai")),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                },
                                title: "next".tr()),
                            SizedBox(
                              height: 30.h,
                            ),
                          ],
                        ),
                      ),
              ],
            ),
          ),
        );
      },
    );
  }
}
