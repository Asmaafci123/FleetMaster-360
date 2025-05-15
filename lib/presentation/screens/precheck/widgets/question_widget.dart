import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/data/models/question_model/question_model.dart';

import '../../../../core/thems/app_colors.dart';
class QuestionWidget extends StatelessWidget {
  final int? index;
  final Color? questionColor;
  final QuestionModel question;
  final dynamic answer;
  final void Function(bool?)? onChangedCheck1;
  final void Function(bool?)? onChangedCheck2;
  const QuestionWidget({super.key,
    required this.index,
    required this.questionColor,
    required this.question,
    required this.answer,
    required this.onChangedCheck1,
    required this.onChangedCheck2,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 7,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("${index! + 1} .",
                  style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      color: questionColor,
                      fontFamily: "Almarai")),
              Expanded(
                flex: 7,
                child: Text(
                  question.questionName??
                      "",
                  style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                      color: questionColor,
                      fontFamily: "Almarai"),
                  maxLines: 3,
                ),
              ),
            ],
          ),
        ),
        Spacer(),
        Checkbox(
          checkColor: answer ==
              question.questionNAnswers![0].answerValue
              ? (question
              .questionNAnswers![0].answerValue ==
              true
              ? Colors.green
              : AppColors.redColor)
              : Colors.grey,
          fillColor: MaterialStateProperty.resolveWith<Color>(
                (states) {
              return Colors.white; // اللون الداخلي دائماً أبيض
            },
          ),
          side: MaterialStateBorderSide.resolveWith(
                (states) {
              bool isSelected =  answer ==
                  question
                      .questionNAnswers![0].answerValue;

              Color sideColor = question
                  .questionNAnswers![0]
                  .answerValue ==
                  true
                  ? Colors.green
                  : AppColors.redColor;

              return BorderSide(
                color: isSelected ? sideColor : Colors.grey,
                width: isSelected ? 2.0 : 1.0,
              );
            },
          ),
          value: answer==
              question
                  .questionNAnswers![0].answerValue,
          onChanged: onChangedCheck1
        ),
        SizedBox(width: 10.w),
        Checkbox(
          checkColor: answer ==
              question
                  .questionNAnswers![1].answerValue
              ? (question
              .questionNAnswers![1].answerValue ==
              true
              ? Colors.green
              : AppColors.redColor)
              : Colors.grey,
          fillColor: MaterialStateProperty.resolveWith<Color>(
                (states) {
              return Colors.white; // اللون الداخلي دائماً أبيض
            },
          ),
          side: MaterialStateBorderSide.resolveWith(
                (states) {
              bool isSelected =  answer ==
                  question
                      .questionNAnswers![1].answerValue;

              Color sideColor = question
                  .questionNAnswers![1]
                  .answerValue ==
                  true
                  ? Colors.green
                  : AppColors.redColor;

              return BorderSide(
                color: isSelected ? sideColor : Colors.grey,
                width: isSelected ? 2.0 : 1.0,
              );
            },
          ),
          value: answer==
              question
                  .questionNAnswers![1].answerValue,
          onChanged:onChangedCheck2
        ),
      ],
    );
  }
}
