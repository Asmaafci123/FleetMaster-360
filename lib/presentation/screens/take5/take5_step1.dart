import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/presentation/screens/take5/widgets/headline.dart';
import 'package:fms/presentation/screens/take5/widgets/question.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/thems/app_colors.dart';
import '../../../injection_container.dart';
import '../../../logic/take5/take5_cubit.dart';
import '../../../logic/take5/take5_state.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/main_button.dart';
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
  void initState()
  {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Take5Cubit.get(context).getTake5Data();
    });
  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<Take5Cubit, Take5States>(
      listener: (context, state) {
        if (state is GetTake5DataFail) {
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
      },
      builder: (context, state) {
        var cubit=Take5Cubit.get(context);
        print("*******************************************************");
        print(AppConstants.take5dataModel);
        print("*******************************************************");
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: CustomAppBar(
              title: "الفحص الأولي للموقع",
              onMenuPressed: () {},
              onNotificationPressed: () {}),
          body: (state is GetTake5DataLoading && AppConstants.take5dataModel?.stepOne==null)
              ? Scaffold(
                  backgroundColor: Color(0xFFF9F9F9),
                  body: Center(
                    child: CircularProgressIndicator(
                      color: AppColors.mainColor,
                    ),
                  ),
                )
              : Padding(
                padding: EdgeInsets.symmetric(
                    vertical: 10.h, horizontal: 15.w),
                child: Column(
                  children: [
                    Text(
                      '📌 خطوات هامة قبل فحص الموقع:',
                      style: TextStyle(
                          fontSize: 22.sp,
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
                    FormBuilder(
                      //     key: _formKey,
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
                            height: 300.h,
                            child: Scrollbar(
                              thickness: 6,
                              radius: Radius.circular(10.r),
                              thumbVisibility: true,
                              child: ListView.separated(
                                itemCount: AppConstants.take5dataModel?.stepOne?.length ?? 0,
                                separatorBuilder: (context, index) => SizedBox(height: 5.h),
                                itemBuilder: (context, index) =>
                                    Question(index: index, category: 0, question:AppConstants.take5dataModel?.stepOne?[index], answers:Take5Cubit.get(context).step1Answer,),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 30.h,
                          ),
                          MainButton(
                              onPressed: () {
                                // if (_formKey.currentState?.validate() ==
                                //     true) {
                                //   cubit.toggleToDangers();
                                // }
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
                                              0.6, // تحديد أقصى ارتفاع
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
                                                          cubit.falseQuestionsStep1[index].questionName??"",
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
                                            itemCount:cubit.falseQuestionsStep1.length),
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
                                            Navigator.of(context)
                                                .pop(); // إغلاق الـ dialog
                                            Navigator.of(context).pushReplacement(
                                              PageRouteBuilder(
                                                transitionDuration: Duration(milliseconds: 500),
                                                pageBuilder: (_, __, ___) => RiskSelectionScreen(),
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
