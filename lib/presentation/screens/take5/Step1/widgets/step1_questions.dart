import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/logic/take5/take5_cubit.dart';
import 'package:fms/presentation/screens/take5/onsite_risks/dangers_screen.dart';
import 'package:fms/presentation/screens/take5/widgets/custom_yes_no_widget.dart';
import 'package:fms/presentation/screens/take5/widgets/headline.dart';
import 'package:fms/presentation/screens/take5/widgets/question.dart';
import 'package:fms/presentation/widgets/main_button.dart';
import '../../widgets/confirm_dialog.dart';

class Step1Questions extends StatefulWidget {
  const Step1Questions({super.key});

  @override
  State<Step1Questions> createState() => _Step1QuestionsState();
}

class _Step1QuestionsState extends State<Step1Questions> {
  @override
  Widget build(BuildContext context) {
    return FormBuilder(
      //    key: _formKey,
      autovalidateMode: AutovalidateMode.disabled,
      child: Column(
        children: [
          Headline(
            icon: Icons.check,
            title: "answer these questions".tr(),
          ),
          const CustomYesNoWidget(),
          SizedBox(
            height: 10.h,
          ),
         if(AppConstants.take5dataModel?.stepOne!=null && Take5Cubit.get(context).step1Answer.isNotEmpty)
          Column(
            children: [
              SizedBox(
                height: 320.h,
                child: Scrollbar(
                  thickness: 6,
                  radius: Radius.circular(10.r),
                  thumbVisibility: true,
                  child: ListView.separated(
                    itemCount: AppConstants.take5dataModel?.stepOne?.length ?? 0,
                    separatorBuilder: (context, index) => SizedBox(height: 0.h),
                    itemBuilder: (context, index) => Question(
                      index: index,
                      category: 0,
                      question: AppConstants.take5dataModel?.stepOne?[index],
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
                        return ConfirmDialog(falseQuestions: cubit.falseQuestionsStep1,onPressed: () {
                          Navigator.of(context).pop();
                          Navigator.of(context)
                              .pushNamed(RiskSelectionScreen.routeName);
                        },);
                      },
                    );
                  },
                  title: "next".tr()),
              SizedBox(
                height: 30.h,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
