import 'package:flutter/material.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/data/models/question_model/question_model.dart';
import 'cancle_button.dart';
import 'confirm_button.dart';
import '../Step1/widgets/custom_confirm_step1_false_answers_widget.dart';

class ConfirmDialog extends StatelessWidget {
  final List<QuestionModel> falseQuestions;
  final void Function()? onPressed;
  const ConfirmDialog({super.key,required this.falseQuestions,required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Center(
        child: Text(
          'تأكيد الفحص',
          style: TextStyles.font24Medium(
            context,
          ).copyWith(color: AppColors.textPrimary),
        ),
      ),
      content: CustomConfirmStepFalseAnswersWidget(falseQuestions:falseQuestions,),
      actions: [
        CancelButton(
          title: 'إلغاء',
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        ConfirmButton(
          onPressed: onPressed,
          title: 'تأكيد',
        ),
      ],
    );
  }
}
