import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/data/models/question_model/question_model.dart';
import 'package:fms/logic/take5/take5_cubit.dart';
import '../../../../core/thems/app_colors.dart';

class Question extends StatelessWidget {
  final int index;
  final int category;
  final QuestionModel? question;
  final bool? answers;
  const Question({super.key,required this.index,required this.category,required this.question,required this.answers});


  @override
  Widget build(BuildContext context) {
    var cubit=Take5Cubit.get(context);
    return Row(
      children: [
        Expanded(
          flex: 7,
          child: Row(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Text(
                  "${index + 1} .",
                style: TextStyles.font18Medium(
                  context,
                ).copyWith(color: AppColors.textPrimary),),
              Expanded(
                flex: 7,
                child: Text(
                  question?.questionName??"",
                  style: TextStyles.font18Medium(
                    context,
                  ).copyWith(color: AppColors.textPrimary),
                  maxLines: 3,
                ),
              ),
            ],
          ),
        ),
        const Spacer(),
        Checkbox(
          checkColor:
          Colors.green, // لون علامة الصح
          fillColor: MaterialStateProperty
              .resolveWith<Color>(
                (states) {
              return Colors
                  .white;
            },
          ),
          side: MaterialStateBorderSide
              .resolveWith(
                (states) {
              if (answers  == true) {
                return const BorderSide(
                    color: Colors.green,
                    width:
                    2.0);
              }
              return const BorderSide(
                  color: Colors.grey,
                  width:
                  1.0);
            },
          ),
          value: answers == true,
          onChanged: (value) {
            cubit.changeAnswerValue(category, true, index, question!);
          },
        ),
        SizedBox(width: 10.w),
        Checkbox(
          checkColor: AppColors
              .redColor,
          fillColor: MaterialStateProperty
              .resolveWith<Color>(
                (states) {
              return Colors
                  .white;
            },
          ),
          side: MaterialStateBorderSide
              .resolveWith(
                (states) {
              if (answers  == false) {
                return BorderSide(
                    color: AppColors.redColor,
                    width:
                    2.0);
              }
              return BorderSide(
                  color: Colors.grey,
                  width:
                  1.0); // لون الحدود الافتراضي
            },
          ),
          value: answers == false,
          onChanged: (value) {
            cubit.changeAnswerValue(category,false, index, question!);
          },
        ),
      ],
    );
  }
}
