import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/data/models/question_model/question_model.dart';
import 'package:fms/logic/take5/take5_cubit.dart';
import '../../../../core/thems/app_colors.dart';

class Question extends StatelessWidget {
  final int index;
  final int category;
  final QuestionModel? question;
  final List answers;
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
                  style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight:
                      FontWeight.w800,
                      color: Colors.black,
                      fontFamily: "Almarai")),
              Expanded(
                flex: 7,
                child: Text(
                  question?.questionName??"",
                  style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight:
                      FontWeight.w600,
                      color: Colors.black,
                      fontFamily: "Almarai"),
                  maxLines: 3,
                ),
              ),
            ],
          ),
        ),
        Spacer(),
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
              if (answers[index]  == true) {
                return BorderSide(
                    color: Colors.green,
                    width:
                    2.0);
              }
              return BorderSide(
                  color: Colors.grey,
                  width:
                  1.0);
            },
          ),
          value: answers[index] == true,
          onChanged: (value) {
            cubit.changeAnswerValue(category, true, index, question!);
          },
        ),
        SizedBox(width: 10.w),
        Checkbox(
          checkColor: AppColors
              .redColor, // لون علامة الصح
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
              if (answers[index]  == false) {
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
          value: answers[index] == false,
          onChanged: (value) {
            cubit.changeAnswerValue(category,false, index, question!);
          },
        ),
      ],
    );
  }
}
