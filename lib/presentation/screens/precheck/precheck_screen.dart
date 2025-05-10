import 'package:easy_localization/easy_localization.dart';
import 'package:easy_stepper/easy_stepper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/presentation/screens/maintenance/maintenance_screen.dart';
import 'package:fms/presentation/screens/precheck/widgets/precheck_question.dart';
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
import '../loading/loading_screen.dart';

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
      if (answers[i]==null) {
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
          if(state is ChangeColorSuccess)
            {
            }
          if(state is ChangeAnswerValueSuccess)
            {
            }

          if(state is PostPreCheckResultLoading)
            {
              loadingAlertDialog(context);
            }
          if(state is PostPreCheckResultSuccess)
            {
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
          if(state is PostPreCheckResultFail)
            {
              if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
                showMessageDialog(
                    context: context,
                    isSucceeded: false,
                    message: state.message,
                    onPressedOk: () {
                      logOut(context);
                    });
              } else {
                showMessageDialog(
                  context: context,
                  isSucceeded: false,
                  message: state.message,
                  //onPressedOk: () => Navigator.pop(context),
                );              }
            }
        },
        builder: (context, state) {
          var _cubit = HomeCubit.get(context);
          return Scaffold(
              backgroundColor: Colors.white,
              drawer: CustomDrawer(),
              appBar: CustomAppBar(
                  title: AppStrings.preCheck.tr(),
                  onMenuPressed: () {},
                  onNotificationPressed: () {}),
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
                                ? Flexible(
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 16.w, vertical: 0.h),
                                      child: Column(
                                        children: [
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.fire_truck_outlined,
                                                color: AppColors.redColor,
                                                size: 26.sp,
                                              ),
                                              SizedBox(
                                                width: 5.w,
                                              ),
                                              Text(
                                                  'تمت الاجابة على ${_cubit.answeredInternalCount}  من  ${_cubit.internalExamination.length}',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                      fontSize: 16.sp,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      color: AppColors.redColor,
                                                      fontFamily: "Almarai")),
                                            ],
                                          ),
                                          SizedBox(
                                            height: 10.h,
                                          ),
                                          Row(
                                            children: [
                                              Spacer(),
                                              Text(
                                                  _cubit
                                                          .internalExamination[
                                                              0]
                                                          .questionNAnswers?[0]
                                                          .answerName ??
                                                      "",
                                                  style: TextStyle(
                                                      fontSize: 16.sp,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: Colors.black,
                                                      fontFamily: "Almarai")),
                                              SizedBox(
                                                width: 38.w,
                                              ),
                                              Text(
                                                  _cubit
                                                          .internalExamination[
                                                              0]
                                                          .questionNAnswers?[1]
                                                          .answerName ??
                                                      "",
                                                  style: TextStyle(
                                                      fontSize: 16.sp,
                                                      fontWeight:
                                                          FontWeight.w600,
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
                                            height: 260.h,
                                            child: Scrollbar(
                                              thumbVisibility: true,
                                              controller: _scrollController,
                                              child: ListView.separated(
                                                shrinkWrap: true,
                                                controller: _scrollController,
                                                itemBuilder: (context, index) {
                                                  return Row(
                                                    children: [
                                                      Expanded(
                                                        flex: 7,
                                                        child: Row(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Text("${index + 1} .",
                                                                style: TextStyle(
                                                                    fontSize:
                                                                        18.sp,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    color:_cubit
                                                                        . questionInternalColors[index],
                                                                    fontFamily:
                                                                        "Almarai")),
                                                            Expanded(
                                                              flex: 7,
                                                              child: Text(
                                                                _cubit
                                                                        .internalExamination[
                                                                            index]
                                                                        .questionName ??
                                                                    "",
                                                                style: TextStyle(
                                                                    fontSize:
                                                                        14.sp,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    color:_cubit
                                                                        . questionInternalColors[index],
                                                                    fontFamily:
                                                                        "Almarai"),
                                                                maxLines: 3,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Spacer(),
                                                      Checkbox(
                                                        checkColor: _cubit
                                                                        .answersInternal[
                                                                    index] ==
                                                                _cubit
                                                                    .internalExamination[
                                                                        index]
                                                                    .questionNAnswers![
                                                                        0]
                                                                    .answerValue
                                                            ? (_cubit
                                                                        .internalExamination[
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
                                                        side:
                                                            MaterialStateBorderSide
                                                                .resolveWith(
                                                          (states) {
                                                            bool isSelected = _cubit
                                                                        .answersInternal[
                                                                    index] ==
                                                                _cubit
                                                                    .internalExamination[
                                                                        index]
                                                                    .questionNAnswers![
                                                                        0]
                                                                    .answerValue;
                                              
                                                            Color sideColor = _cubit
                                                                        .internalExamination[
                                                                            index]
                                                                        .questionNAnswers![
                                                                            0]
                                                                        .answerValue ==
                                                                    true
                                                                ? Colors.green
                                                                : AppColors
                                                                    .redColor;
                                              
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
                                                        value: _cubit
                                                                    .answersInternal[
                                                                index] ==
                                                            _cubit
                                                                .internalExamination[
                                                                    index]
                                                                .questionNAnswers![
                                                                    0]
                                                                .answerValue,
                                                        onChanged: (value) {
                                                          _cubit.changeAnswerValue(
                                                              0,
                                                              _cubit
                                                                  .internalExamination[
                                                                      index]
                                                                  .questionNAnswers![
                                                                      0]
                                                                  .answerValue??false,
                                                              index,
                                                              _cubit
                                                                      .internalExamination[
                                                                          index]
                                                                      .questionId ??
                                                                  0);
                                                        },
                                                      ),
                                                      SizedBox(width: 10.w),
                                                      Checkbox(
                                                        checkColor: _cubit
                                                                        .answersInternal[
                                                                    index] ==
                                                                _cubit
                                                                    .internalExamination[
                                                                        index]
                                                                    .questionNAnswers![
                                                                        1]
                                                                    .answerValue
                                                            ? (_cubit
                                                                        .internalExamination[
                                                                            index]
                                                                        .questionNAnswers![
                                                                            1]
                                                                        .answerValue ==
                                                                    true
                                                                ? Colors.green
                                                                : AppColors
                                                                    .redColor)
                                                            : Colors.grey,
                                                        fillColor:
                                                            MaterialStateProperty
                                                                .resolveWith<
                                                                    Color>(
                                                          (states) {
                                                            return Colors
                                                                .white; // اللون الداخلي دائماً أبيض
                                                          },
                                                        ),
                                                        side:
                                                            MaterialStateBorderSide
                                                                .resolveWith(
                                                          (states) {
                                                            bool isSelected = _cubit
                                                                        .answersInternal[
                                                                    index] ==
                                                                _cubit
                                                                    .internalExamination[
                                                                        index]
                                                                    .questionNAnswers![
                                                                        1]
                                                                    .answerValue;
                                              
                                                            Color sideColor = _cubit
                                                                        .internalExamination[
                                                                            index]
                                                                        .questionNAnswers![
                                                                            1]
                                                                        .answerValue ==
                                                                    true
                                                                ? Colors.green
                                                                : AppColors
                                                                    .redColor;
                                              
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
                                                        value: _cubit
                                                                    .answersInternal[
                                                                index] ==
                                                            _cubit
                                                                .internalExamination[
                                                                    index]
                                                                .questionNAnswers![
                                                                    1]
                                                                .answerValue,
                                                        onChanged: (value) {
                                                          _cubit.changeAnswerValue(
                                                              0,
                                                              _cubit
                                                                  .internalExamination[
                                                                      index]
                                                                  .questionNAnswers![
                                                                      1]
                                                                  .answerValue??false,
                                                              index,
                                                              _cubit
                                                                      .internalExamination[
                                                                          index]
                                                                      .questionId ??
                                                                  0);
                                                        },
                                                      ),
                                                    ],
                                                  );
                                                },
                                                separatorBuilder:(context, index) =>SizedBox(height: 0.h,) ,
                                                itemCount: _cubit
                                                    .internalExamination.length,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 20.h,
                                          ),
                                          MainButton(
                                              onPressed: () {
                                                List<int>missed=[];
                                                missed=validateAnswers(_cubit.answersInternal);
                                                if(missed.isEmpty)
                                                {
                                                  setState(() {
                                                    activeStep = 1;
                                                  });
                                                  WidgetsBinding.instance.addPostFrameCallback((_) {
                                                    if (_scrollController.hasClients) {
                                                      _scrollController.jumpTo(0);
                                                    }
                                                  });
                                                }
                                                else
                                                {
                                                  ScaffoldMessenger.of(context).showSnackBar(
                                                    SnackBar(
                                                      content: Text("من فضلك جاوب على كل الأسئلة",
                                                          style: TextStyle(
                                                              fontSize: 16.sp,
                                                              fontWeight:
                                                              FontWeight.w600,
                                                              color: Colors.white,
                                                              fontFamily: "Almarai")),
                                                      backgroundColor:AppColors.redColor,
                                                    ),
                                                  );
                                                  _cubit.changeColors(missed, 0);
                                                }
                                              },
                                              title: "next".tr()),
                                        ],
                                      ),
                                    ),
                                  )
                                : activeStep == 1
                                    ? Flexible(
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 16.w, vertical: 0.h),
                                          child: Column(
                                            children: [
                                              Row(
                                                children: [
                                                  Icon(
                                                    Icons.fire_truck_outlined,
                                                    color: AppColors.redColor,
                                                    size: 26.sp,
                                                  ),
                                                  SizedBox(
                                                    width: 5.w,
                                                  ),
                                                  Text(
                                                      'تمت الاجابه على ${_cubit.answeredExternalCount} من ${_cubit.externalExamination.length}',
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: TextStyle(
                                                          fontSize: 16.sp,
                                                          fontWeight:
                                                              FontWeight.w800,
                                                          color: AppColors
                                                              .redColor,
                                                          fontFamily:
                                                              "Almarai")),
                                                ],
                                              ),
                                              SizedBox(
                                                height: 10.h,
                                              ),
                                              Row(
                                                children: [
                                                  Spacer(),
                                                  Text(
                                                      _cubit
                                                              .externalExamination[
                                                                  0]
                                                              .questionNAnswers?[
                                                                  0]
                                                              .answerName ??
                                                          "",
                                                      style: TextStyle(
                                                          fontSize: 16.sp,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: Colors.black,
                                                          fontFamily:
                                                              "Almarai")),
                                                  SizedBox(
                                                    width: 38.w,
                                                  ),
                                                  Text(
                                                      _cubit
                                                              .externalExamination[
                                                                  0]
                                                              .questionNAnswers?[
                                                                  1]
                                                              .answerName ??
                                                          "",
                                                      style: TextStyle(
                                                          fontSize: 16.sp,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: Colors.black,
                                                          fontFamily:
                                                              "Almarai")),
                                                  SizedBox(
                                                    width: 20.w,
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height: 10.h,
                                              ),
                                              SizedBox(
                                                height: 290.h,
                                                child: Scrollbar(
                                                  thumbVisibility: true,
                                                  controller: _scrollController,
                                                  child: ListView.separated(
                                                    shrinkWrap: true,
                                                    controller: _scrollController,
                                                    itemBuilder:
                                                        (context, index) {
                                                      return Row(
                                                        children: [
                                                          Expanded(
                                                            flex: 7,
                                                            child: Row(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Text(
                                                                    "${index + 1} .",
                                                                    style: TextStyle(
                                                                        fontSize:
                                                                            16.sp,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .w600,
                                                                        color: _cubit.questionExternalColors[index],
                                                                        fontFamily:
                                                                            "Almarai")),
                                                                Expanded(
                                                                  flex: 7,
                                                                  child: Text(
                                                                    _cubit.externalExamination[index]
                                                                            .questionName ??
                                                                        "",
                                                                    style: TextStyle(
                                                                        fontSize:
                                                                            14.sp,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .w500,
                                                                        color: _cubit.questionExternalColors[index],
                                                                        fontFamily:
                                                                            "Almarai"),
                                                                    maxLines: 3,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          Spacer(),
                                                          Checkbox(
                                                            checkColor: _cubit
                                                                .answersExternal[
                                                            index] ==
                                                                _cubit
                                                                    .externalExamination[
                                                                index]
                                                                    .questionNAnswers![
                                                                0]
                                                                    .answerValue
                                                                ? (_cubit
                                                                .externalExamination[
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
                                                            side:
                                                            MaterialStateBorderSide
                                                                .resolveWith(
                                                                  (states) {
                                                                bool isSelected = _cubit
                                                                    .answersExternal[
                                                                index] ==
                                                                    _cubit
                                                                        .externalExamination[
                                                                    index]
                                                                        .questionNAnswers![
                                                                    0]
                                                                        .answerValue;

                                                                Color sideColor = _cubit
                                                                    .externalExamination[
                                                                index]
                                                                    .questionNAnswers![
                                                                0]
                                                                    .answerValue ==
                                                                    true
                                                                    ? Colors.green
                                                                    : AppColors
                                                                    .redColor;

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
                                                            value: _cubit
                                                                .answersExternal[
                                                            index] ==
                                                                _cubit
                                                                    .externalExamination[
                                                                index]
                                                                    .questionNAnswers![
                                                                0]
                                                                    .answerValue,
                                                            onChanged: (value) {
                                                              _cubit.changeAnswerValue(
                                                                  1,
                                                                  _cubit
                                                                      .externalExamination[
                                                                  index]
                                                                      .questionNAnswers![
                                                                  0]
                                                                      .answerValue??false,
                                                                  index,
                                                                  _cubit
                                                                      .externalExamination[
                                                                  index]
                                                                      .questionId ??
                                                                      0);
                                                            },
                                                          ),
                                                          SizedBox(width: 10.w),
                                                          Checkbox(
                                                            checkColor: _cubit
                                                                .answersExternal[
                                                            index] ==
                                                                _cubit
                                                                    .externalExamination[
                                                                index]
                                                                    .questionNAnswers![
                                                                1]
                                                                    .answerValue
                                                                ? (_cubit
                                                                .externalExamination[
                                                            index]
                                                                .questionNAnswers![
                                                            1]
                                                                .answerValue ==
                                                                true
                                                                ? Colors.green
                                                                : AppColors
                                                                .redColor)
                                                                : Colors.grey,
                                                            fillColor:
                                                            MaterialStateProperty
                                                                .resolveWith<
                                                                Color>(
                                                                  (states) {
                                                                return Colors
                                                                    .white; // اللون الداخلي دائماً أبيض
                                                              },
                                                            ),
                                                            side:
                                                            MaterialStateBorderSide
                                                                .resolveWith(
                                                                  (states) {
                                                                bool isSelected = _cubit
                                                                    .answersExternal[
                                                                index] ==
                                                                    _cubit
                                                                        .externalExamination[
                                                                    index]
                                                                        .questionNAnswers![
                                                                    1]
                                                                        .answerValue;

                                                                Color sideColor = _cubit
                                                                    .externalExamination[
                                                                index]
                                                                    .questionNAnswers![
                                                                1]
                                                                    .answerValue ==
                                                                    true
                                                                    ? Colors.green
                                                                    : AppColors
                                                                    .redColor;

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
                                                            value: _cubit
                                                                .answersExternal[
                                                            index] ==
                                                                _cubit
                                                                    .externalExamination[
                                                                index]
                                                                    .questionNAnswers![
                                                                1]
                                                                    .answerValue,
                                                            onChanged: (value) {
                                                              _cubit.changeAnswerValue(
                                                                  1,
                                                                  _cubit
                                                                      .externalExamination[
                                                                  index]
                                                                      .questionNAnswers![
                                                                  1]
                                                                      .answerValue??false,
                                                                  index,
                                                                  _cubit
                                                                      .externalExamination[
                                                                  index]
                                                                      .questionId ??
                                                                      0);
                                                            },
                                                          ),
                                                        ],
                                                      );
                                                    },
                                                    separatorBuilder:(context, index) =>SizedBox(height: 2.h,) ,
                                                    itemCount: _cubit
                                                        .externalExamination
                                                        .length,
                                                  ),
                                                ),
                                              ),
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: MainButton(
                                                        onPressed: () {
                                                          setState(() {
                                                            activeStep = 0;
                                                          });
                                                          WidgetsBinding.instance.addPostFrameCallback((_) {
                                                            if (_scrollController.hasClients) {
                                                              _scrollController.jumpTo(0);
                                                            }
                                                          });
                                                        },
                                                        title: "السابق"),
                                                  ),
                                                  Spacer(),
                                                  Expanded(
                                                    child: MainButton(
                                                        onPressed: () {
                                                          List<int>missed=[];
                                                          missed=validateAnswers(_cubit.answersExternal);
                                                          if(missed.isEmpty)
                                                            {
                                                              setState(() {
                                                                activeStep = 2;
                                                              });
                                                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                                                if (_scrollController.hasClients) {
                                                                  _scrollController.jumpTo(0);
                                                                }
                                                              });
                                                            }
                                                          else
                                                            {
                                                              ScaffoldMessenger.of(context).showSnackBar(
                                                                SnackBar(
                                                                  content: Text("من فضلك جاوب على كل الأسئلة",
                                                                      style: TextStyle(
                                                                          fontSize: 16.sp,
                                                                          fontWeight:
                                                                          FontWeight.w600,
                                                                          color: Colors.white,
                                                                          fontFamily: "Almarai")),
                                                                  backgroundColor:AppColors.redColor,
                                                                ),
                                                              );
                                                              _cubit.changeColors(missed, 1);
                                                            }
                                                        },
                                                        title: "next".tr()),
                                                  )
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      )
                                    : Flexible(
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 16.w, vertical: 0.h),
                                          child: Column(
                                            children: [
                                              Row(
                                                children: [
                                                  Icon(
                                                    Icons.fire_truck_outlined,
                                                    color: AppColors.redColor,
                                                    size: 26.sp,
                                                  ),
                                                  SizedBox(
                                                    width: 5.w,
                                                  ),
                                                  Text(
                                                      'تمت الاجابه على  ${_cubit.answeredMechanicsCount} من  ${_cubit.mechanics.length}',
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: TextStyle(
                                                          fontSize: 16.sp,
                                                          fontWeight:
                                                              FontWeight.w800,
                                                          color: AppColors
                                                              .redColor,
                                                          fontFamily:
                                                              "Almarai")),
                                                ],
                                              ),
                                              SizedBox(
                                                height: 10.h,
                                              ),
                                              Row(
                                                children: [
                                                  Spacer(),
                                                  Text(
                                                      _cubit
                                                              .mechanics[0]
                                                              .questionNAnswers?[
                                                                  0]
                                                              .answerName ??
                                                          "",
                                                      style: TextStyle(
                                                          fontSize: 16.sp,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: Colors.black,
                                                          fontFamily:
                                                              "Almarai")),
                                                  SizedBox(
                                                    width: 38.w,
                                                  ),
                                                  Text(
                                                      _cubit
                                                              .mechanics[0]
                                                              .questionNAnswers?[
                                                                  1]
                                                              .answerName ??
                                                          "",
                                                      style: TextStyle(
                                                          fontSize: 16.sp,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: Colors.black,
                                                          fontFamily:
                                                              "Almarai")),
                                                  SizedBox(
                                                    width: 20.w,
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height: 10.h,
                                              ),
                                              SizedBox(
                                                height: 290.h,
                                                child: Scrollbar(
                                                  thumbVisibility: true,
                                                  controller: _scrollController,
                                                  child: ListView.builder(
                                                    controller: _scrollController,
                                                    shrinkWrap: true,
                                                    itemBuilder:
                                                        (context, index) {
                                                      return Row(
                                                        children: [
                                                          Expanded(
                                                            flex: 7,
                                                            child: Row(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Text(
                                                                    "${index + 1} .",
                                                                    style: TextStyle(
                                                                        fontSize:
                                                                            16.sp,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .w600,
                                                                        color: _cubit.questionMechanicsColors[index],
                                                                        fontFamily:
                                                                            "Almarai")),
                                                                Expanded(
                                                                  flex: 7,
                                                                  child: Text(
                                                                    _cubit.mechanics[index]
                                                                            .questionName ??
                                                                        "",
                                                                    style: TextStyle(
                                                                        fontSize:
                                                                            14.sp,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .w500,
                                                                        color: _cubit.questionMechanicsColors[index],
                                                                        fontFamily:
                                                                            "Almarai"),
                                                                    maxLines: 3,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          Spacer(),
                                                          Checkbox(
                                                            checkColor: _cubit
                                                                .answersMechanics[
                                                            index] ==
                                                                _cubit
                                                                    .mechanics[
                                                                index]
                                                                    .questionNAnswers![
                                                                0]
                                                                    .answerValue
                                                                ? (_cubit
                                                                .mechanics[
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
                                                            side:
                                                            MaterialStateBorderSide
                                                                .resolveWith(
                                                                  (states) {
                                                                bool isSelected = _cubit
                                                                    .answersMechanics[
                                                                index] ==
                                                                    _cubit
                                                                        .mechanics[
                                                                    index]
                                                                        .questionNAnswers![
                                                                    0]
                                                                        .answerValue;

                                                                Color sideColor = _cubit
                                                                    .mechanics[
                                                                index]
                                                                    .questionNAnswers![
                                                                0]
                                                                    .answerValue ==
                                                                    true
                                                                    ? Colors.green
                                                                    : AppColors
                                                                    .redColor;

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
                                                            value: _cubit
                                                                .answersMechanics[
                                                            index] ==
                                                                _cubit
                                                                    .mechanics[
                                                                index]
                                                                    .questionNAnswers![
                                                                0]
                                                                    .answerValue,
                                                            onChanged: (value) {
                                                              _cubit.changeAnswerValue(
                                                                  2,
                                                                  _cubit
                                                                      .mechanics[
                                                                  index]
                                                                      .questionNAnswers![
                                                                  0]
                                                                      .answerValue??false,
                                                                  index,
                                                                  _cubit
                                                                      .mechanics[
                                                                  index]
                                                                      .questionId ??
                                                                      0);
                                                            },
                                                          ),
                                                          SizedBox(width: 10.w),
                                                          Checkbox(
                                                            checkColor: _cubit
                                                                .answersMechanics[
                                                            index] ==
                                                                _cubit
                                                                    .mechanics[
                                                                index]
                                                                    .questionNAnswers![
                                                                1]
                                                                    .answerValue
                                                                ? (_cubit
                                                                .mechanics[
                                                            index]
                                                                .questionNAnswers![
                                                            1]
                                                                .answerValue ==
                                                                true
                                                                ? Colors.green
                                                                : AppColors
                                                                .redColor)
                                                                : Colors.grey,
                                                            fillColor:
                                                            MaterialStateProperty
                                                                .resolveWith<
                                                                Color>(
                                                                  (states) {
                                                                return Colors
                                                                    .white; // اللون الداخلي دائماً أبيض
                                                              },
                                                            ),
                                                            side:
                                                            MaterialStateBorderSide
                                                                .resolveWith(
                                                                  (states) {
                                                                bool isSelected = _cubit
                                                                    .answersMechanics[
                                                                index] ==
                                                                    _cubit
                                                                        .mechanics[
                                                                    index]
                                                                        .questionNAnswers![
                                                                    1]
                                                                        .answerValue;

                                                                Color sideColor = _cubit
                                                                    .mechanics[
                                                                index]
                                                                    .questionNAnswers![
                                                                1]
                                                                    .answerValue ==
                                                                    true
                                                                    ? Colors.green
                                                                    : AppColors
                                                                    .redColor;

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
                                                            value: _cubit
                                                                .answersMechanics[
                                                            index] ==
                                                                _cubit
                                                                    .mechanics[
                                                                index]
                                                                    .questionNAnswers![
                                                                1]
                                                                    .answerValue,
                                                            onChanged: (value) {
                                                              _cubit.changeAnswerValue(
                                                                  2,
                                                                  _cubit
                                                                      .mechanics[
                                                                  index]
                                                                      .questionNAnswers![
                                                                  1]
                                                                      .answerValue??false,
                                                                  index,
                                                                  _cubit
                                                                      .mechanics[
                                                                  index]
                                                                      .questionId ??
                                                                      0);
                                                            },
                                                          ),
                                                        ],
                                                      );
                                                    },
                                                    itemCount:
                                                        _cubit.mechanics.length,
                                                  ),
                                                ),
                                              ),
                                              Row(
                                                children: [
                                                  Flexible(
                                                    child: MainButton(
                                                        onPressed: () {
                                                          setState(() {
                                                            activeStep = 1;
                                                          });
                                                          WidgetsBinding.instance.addPostFrameCallback((_) {
                                                            if (_scrollController.hasClients) {
                                                              _scrollController.jumpTo(0);
                                                            }
                                                          });
                                                        },
                                                        title: "السابق"),
                                                  ),
                                                  Spacer(),
                                                  Flexible(child: MainButton(
                                                      onPressed: () {
                                                        if (validateAnswers(_cubit.answersMechanics).isEmpty) {
                                                          _cubit.postPreCheckResult();
                                                        } else {
                                                          ScaffoldMessenger.of(context).showSnackBar(
                                                            SnackBar(
                                                              content: Text("من فضلك جاوب على كل الأسئلة",
                                                                  style: TextStyle(
                                                                      fontSize: 16.sp,
                                                                      fontWeight:
                                                                      FontWeight.w600,
                                                                      color: Colors.white,
                                                                      fontFamily: "Almarai")),
                                                              backgroundColor:AppColors.redColor,
                                                            ),
                                                          );
                                                        }
                                                      },
                                                   //  onPressed: (){
                                                   // //   Navigator.pushNamed(context,CarInspectionScreen.routeName);
                                                   //    Navigator.pushNamed(context,WeightDetailsPage.routeName);
                                                   //  },
                                                      title: "ارسال"))
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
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
