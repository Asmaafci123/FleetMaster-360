import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/data/models/question_model/question_model.dart';


class CustomConfirmStepFalseAnswersWidget extends StatelessWidget {
  final List<QuestionModel> falseQuestions;
  const CustomConfirmStepFalseAnswersWidget(
      {super.key, required this.falseQuestions});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250.w,
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.6,
      ),
      child: ListView.separated(
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${index + 1} .",
                      style: TextStyles.font20Medium(
                        context,
                      ).copyWith(color: AppColors.primaryDark),
                    ),
                    Expanded(
                      child: Text(
                        falseQuestions[index].questionName ?? "",
                        style: TextStyles.font20Medium(
                          context,
                        ).copyWith(color: AppColors.primaryDark),
                      ),
                    ),
                  ],
                ),
                Text(
                  'الإجابة: لا',
                  style: TextStyles.font20Medium(
                    context,
                  ).copyWith(color: AppColors.redColor),
                ),
              ],
            );
          },
          separatorBuilder: (context, index) => SizedBox(
                height: 5.h,
              ),
          itemCount: falseQuestions.length),
    );
  }
}
