import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/presentation/screens/precheck/widgets/question_widget.dart';
import '../../../../data/models/question_model/question_model.dart';
import '../../../../logic/home/home_cubit.dart';
import 'answer_widget.dart';
import 'info_list.dart';

class PreCheckItem extends StatelessWidget {
  final int? answeredCount;
  final int? totalCount;
  final String? firstAnswerName;
  final String? secondAnswerName;
  final ScrollController? scrollController;
  final List<QuestionModel> examination;
  final List<Color> questionColors;
  final List answers;
  final int? category;

  const PreCheckItem({super.key,
    required this.answeredCount,
    required this.totalCount,
    required this.firstAnswerName,
    required this.secondAnswerName,
    required this.scrollController,
    required this.examination,
    required this.questionColors,
    required this.answers,
  required this.category});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InfoList(
          totalCount: totalCount,
          answeredInternalCount: answeredCount,
        ),
        SizedBox(
          height: 10.h,
        ),
        AnswerWidget(
          firstAnswerName: firstAnswerName ?? "",
          secondAnswerName: secondAnswerName ?? "",
        ),
        SizedBox(
          height: 10.h,
        ),
        Expanded(
          child: Scrollbar(
            thumbVisibility: true,
            controller: scrollController,
            child: ListView.builder(
              shrinkWrap: true,
              controller: scrollController,
              itemBuilder: (context, index) {
                return  QuestionWidget(index: index,
                  questionColor:  questionColors[index],
                  question:examination[index],
                  answer: answers[index] ,
                  onChangedCheck1: (value) {
                    HomeCubit.get(context).changeAnswerValue(
                        category??0,
                        examination[index]
                            .questionNAnswers![0].answerValue ??
                            false,
                        index,
                        examination[index].questionId ??
                            0);
                  },
                  onChangedCheck2: (value) {
                    HomeCubit.get(context).changeAnswerValue(
                        category??0,
                        examination[index]
                            .questionNAnswers![1].answerValue ??
                            false,
                        index,
                        examination[index].questionId ??
                            0);
                  },);
              },
              itemCount: examination.length,
            ),
          ),
        ),
      ],
    );
  }
}
