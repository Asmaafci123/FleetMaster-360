import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../data/models/precheck_question_model/preCheck_question_model.dart';
class FirstAidKitItem extends StatelessWidget {
  final PreCheckQuestionModel item;
  const FirstAidKitItem({super.key,required this.item});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.check_circle_outline,
            color: Colors.green, size: 16.sp),
        SizedBox(width: 6.w),
        Expanded(
          child: Text(
            item.questionName??"",
            style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.normal,
                color: Colors.black,
                fontFamily: "Almarai"),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
