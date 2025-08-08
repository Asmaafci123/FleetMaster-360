import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/utils/app_styles.dart';
class CustomYesNoWidget extends StatelessWidget {
  const CustomYesNoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  Row(
      children: [
        const Spacer(),
        Text(
          AppConstants.take5dataModel?.stepOne?[0]
              .questionNAnswers?[0].answerName ??
              'نعم',
          style: TextStyles.font22Medium(
            context,
          ).copyWith(color: const Color(0xFF4CAF50)),),
        SizedBox(
          width: 30.w,
        ),
        Text(
          AppConstants.take5dataModel?.stepOne?[0]
              .questionNAnswers?[1].answerName ??
              "لا",
          style: TextStyles.font22Medium(
            context,
          ).copyWith(color:const Color(0xFFD32F2F)),),
        SizedBox(
          width: 20.w,
        ),
      ],
    );
  }
}
