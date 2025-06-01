import 'package:easy_localization/easy_localization.dart';
import 'package:easy_stepper/easy_stepper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/presentation/screens/precheck/widgets/precheck_item.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import '../../../core/thems/app_colors.dart';
import '../../../injection_container.dart';
import '../../../logic/home/home_cubit.dart';
import '../../../logic/home/home_states.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../helper.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_drawer.dart';
import '../../widgets/main_button.dart';
import '../notification/notification_screen.dart';

class PreCheckScreen extends StatefulWidget {
  static const routeName = 'PreCheckScreen';
  const PreCheckScreen({super.key});

  @override
  State<PreCheckScreen> createState() => _PreCheckScreenState();
}

class _PreCheckScreenState extends State<PreCheckScreen> {
  int activeStep = 0;
  bool isChecked = false;
  late ScrollController _scrollController;
  late HomeCubit cubit;
  List<int> validateAnswers(List answers) {
    List<int> invalidIndexes = [];
    for (int i = 0; i < answers.length; i++) {
      if (answers[i] == null) {
        invalidIndexes.add(i);
      }
    }
    return invalidIndexes;
  }

  @override
  void initState() {
    super.initState();
    // نجيب الكيوبت وننفذ عليه الميثود بعد الإنشاء
    cubit = sl<HomeCubit>();
    cubit.getPreCheckQuestions();
    _scrollController = ScrollController();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<HomeCubit>()..getPreCheckQuestions(),
      child: BlocConsumer<HomeCubit, HomeStates>(
        listener: (context, state) {
          if (state is ChangeColorSuccess) {}
          if (state is ChangeAnswerValueSuccess) {}

          if (state is PostPreCheckResultLoading) {
            loadingAlertDialog(context);
          }
          if (state is PostPreCheckResultSuccess) {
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
          if (state is PostPreCheckResultFail) {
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
        },
        builder: (context, state) {
          var _cubit = HomeCubit.get(context);
          return Scaffold(
              backgroundColor: Colors.white,
              drawer: CustomDrawer(),
              appBar: PreferredSize(
                preferredSize: Size.fromHeight(kToolbarHeight),
                child: Builder(
                  builder: (context) => CustomAppBar(
                      title: AppStrings.preCheck.tr(),
                    onMenuPressed: () {
                      Scaffold.of(context).openDrawer();
                    },
                      onNotificationPressed: () {
                        Navigator.of(context)
                            .pushNamed(NotificationScreen.routeName);
                      }
                  ),
                ),
              ),
              body: SafeArea(
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 10.h, horizontal: 14.w),
                  child: (state is GetPreCheckQuestionsLoading)
                      ? Scaffold(
                          backgroundColor: AppColors.whiteColor,
                          body: Center(
                            child: CircularProgressIndicator(
                              color: AppColors.mainColor,
                            ),
                          ),
                        )
                      : Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.warning,
                                  color: Colors.orangeAccent,
                                  size: 24.sp,
                                ),
                                Expanded(
                                  child: Text(
                                    "يرجى التأكد من جميع عناصر السلامة قبل بدء الرحلة لضمان القيادة الآمنة.",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.black,
                                        fontFamily: "Almarai",
                                        height: 2),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            EasyStepper(
                                activeStep: activeStep,
                                lineStyle: LineStyle(lineLength: 65.w),
                                stepShape: StepShape.circle,
                                stepBorderRadius: 15,
                                borderThickness: 2,
                                stepRadius: 26,
                                finishedStepBorderColor: Colors.green,
                                finishedStepTextColor: Colors.green,
                                finishedStepBackgroundColor: Colors.green,
                                activeStepIconColor: Colors.deepOrange,
                                showLoadingAnimation: false,
                                defaultStepBorderType: BorderType.normal,
                                activeStepBackgroundColor: AppColors.mainColor,
                                unreachedStepBackgroundColor:
                                    AppColors.greyColor,
                                steps: [
                                  EasyStep(
                                    customStep: ClipRRect(
                                      borderRadius: BorderRadius.circular(15),
                                      child: Opacity(
                                          opacity: activeStep >= 0 ? 1 : 0.3,
                                          child: Icon(
                                            Icons.fire_truck_outlined,
                                            color: Colors.white,
                                            size: 26.sp,
                                          )),
                                    ),
                                    customTitle: Text('فحص  داخلي للشاحنة',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.mainColor,
                                            fontFamily: "Almarai")),
                                  ),
                                  EasyStep(
                                    customStep: ClipRRect(
                                      borderRadius: BorderRadius.circular(15),
                                      child: GestureDetector(
                                        child: Opacity(
                                            opacity: activeStep >= 0 ? 1 : 0.3,
                                            child: Icon(
                                              Icons.fire_truck_outlined,
                                              color: Colors.white,
                                              size: 26.sp,
                                            )),
                                      ),
                                    ),
                                    customTitle: Text('فحص  خارجي للشاحنة',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.mainColor,
                                            fontFamily: "Almarai")),
                                  ),
                                  EasyStep(
                                    customStep: ClipRRect(
                                      borderRadius: BorderRadius.circular(15),
                                      child: GestureDetector(
                                        child: Opacity(
                                            opacity: activeStep >= 0 ? 1 : 0.3,
                                            child: Icon(
                                              Icons.fire_truck_outlined,
                                              color: Colors.white,
                                              size: 26.sp,
                                            )),
                                      ),
                                    ),
                                    customTitle: Text('ميكانيكا',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.mainColor,
                                            fontFamily: "Almarai")),
                                  ),
                                ]),
                            activeStep == 0
                                ? Expanded(
                                    flex: 7,
                                    child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 16.w, vertical: 0.h),
                                        child: PreCheckItem(
                                          category: 0,
                                          answeredCount:
                                              _cubit.answeredInternalCount,
                                          totalCount:
                                              _cubit.internalExamination.length,
                                          firstAnswerName: _cubit
                                                  .internalExamination[0]
                                                  .questionNAnswers?[0]
                                                  .answerName ??
                                              "",
                                          secondAnswerName: _cubit
                                                  .internalExamination[0]
                                                  .questionNAnswers?[1]
                                                  .answerName ??
                                              "",
                                          scrollController: _scrollController,
                                          examination:
                                              _cubit.internalExamination,
                                          questionColors:
                                              _cubit.questionInternalColors,
                                          answers: _cubit.answersInternal,
                                        )),
                                  )
                                : activeStep == 1
                                    ? Expanded(
                                        flex: 7,
                                        child: Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 16.w,
                                                vertical: 0.h),
                                            child: PreCheckItem(
                                              category: 1,
                                              answeredCount:
                                                  _cubit.answeredExternalCount,
                                              totalCount: _cubit
                                                  .externalExamination.length,
                                              firstAnswerName: _cubit
                                                      .externalExamination[0]
                                                      .questionNAnswers?[0]
                                                      .answerName ??
                                                  "",
                                              secondAnswerName: _cubit
                                                      .externalExamination[0]
                                                      .questionNAnswers?[1]
                                                      .answerName ??
                                                  "",
                                              scrollController:
                                                  _scrollController,
                                              examination:
                                                  _cubit.externalExamination,
                                              questionColors:
                                                  _cubit.questionExternalColors,
                                              answers: _cubit.answersExternal,
                                            )),
                                      )
                                    : Expanded(
                                        flex: 7,
                                        child: Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 16.w,
                                                vertical: 0.h),
                                            child: PreCheckItem(
                                              category: 2,
                                              answeredCount:
                                                  cubit.answeredMechanicsCount,
                                              totalCount:
                                                  _cubit.mechanics.length,
                                              firstAnswerName: _cubit
                                                      .mechanics[0]
                                                      .questionNAnswers?[0]
                                                      .answerName ??
                                                  "",
                                              secondAnswerName: _cubit
                                                      .mechanics[0]
                                                      .questionNAnswers?[1]
                                                      .answerName ??
                                                  "",
                                              scrollController:
                                                  _scrollController,
                                              examination: _cubit.mechanics,
                                              questionColors: _cubit
                                                  .questionMechanicsColors,
                                              answers: _cubit.answersMechanics,
                                            )),
                                      ),
                            Spacer(),
                            Row(
                              children: [
                                activeStep != 0
                                    ? Expanded(
                                        child: MainButton(
                                            onPressed: () {
                                              setState(() {
                                                activeStep--;
                                              });
                                              WidgetsBinding.instance
                                                  .addPostFrameCallback((_) {
                                                if (_scrollController
                                                    .hasClients) {
                                                  _scrollController.jumpTo(0);
                                                }
                                              });
                                            },
                                            title: "السابق"),
                                      )
                                    : SizedBox(),
                                activeStep != 0 ? Spacer() : SizedBox(),
                                Expanded(
                                  child: MainButton(
                                      onPressed: activeStep == 2
                                          ? () {
                                              if (validateAnswers(
                                                      _cubit.answersMechanics)
                                                  .isEmpty) {
                                                _cubit.postPreCheckResult();
                                              } else {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                        "من فضلك جاوب على كل الأسئلة",
                                                        style: TextStyle(
                                                            fontSize: 16.sp,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            color: Colors.white,
                                                            fontFamily:
                                                                "Almarai")),
                                                    backgroundColor:
                                                        AppColors.redColor,
                                                  ),
                                                );
                                              }
                                            }
                                          : () {
                                              List<int> missed = [];
                                              missed = validateAnswers(
                                                  activeStep == 0
                                                      ? _cubit.answersInternal
                                                      : activeStep == 1
                                                          ? _cubit
                                                              .answersExternal
                                                          : _cubit
                                                              .answersMechanics);
                                              if (missed.isEmpty) {
                                                setState(() {
                                                  activeStep++;
                                                });
                                                WidgetsBinding.instance
                                                    .addPostFrameCallback((_) {
                                                  if (_scrollController
                                                      .hasClients) {
                                                    _scrollController.jumpTo(0);
                                                  }
                                                });
                                              } else {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                        "من فضلك جاوب على كل الأسئلة",
                                                        style: TextStyle(
                                                            fontSize: 16.sp,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            color: Colors.white,
                                                            fontFamily:
                                                                "Almarai")),
                                                    backgroundColor:
                                                        AppColors.redColor,
                                                  ),
                                                );
                                                _cubit.changeColors(
                                                    missed, activeStep);
                                              }
                                            },
                                      title: "next".tr()),
                                )
                              ],
                            )
                          ],
                        ),
                ),
              ));
        },
      ),
    );
  }
}
