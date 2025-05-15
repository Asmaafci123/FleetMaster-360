import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class AnswerWidget extends StatelessWidget {
  final String? firstAnswerName;
  final String? secondAnswerName;
  const AnswerWidget({super.key,required this.firstAnswerName,required this.secondAnswerName});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Spacer(),
        Text(
            firstAnswerName??"",
            style: TextStyle(
                fontSize: 16.sp,
                fontWeight:
                FontWeight.w600,
                color: Colors.black,
                fontFamily: "Almarai")),
        SizedBox(
          width: 38.w,
        ),
        Text(secondAnswerName??"",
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
    );
  }
}
