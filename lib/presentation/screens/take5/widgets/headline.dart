import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class Headline extends StatelessWidget {
  final String title;
  final String icon;
  const Headline({super.key,required this.title,required this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(icon,style: TextStyle(
            fontSize:22.sp,
            fontWeight: FontWeight.w800,
            color:Colors.black,
            fontFamily: "Almarai")),
        SizedBox(
          width: 5.w,
        ),
        Text(title,style: TextStyle(
            fontSize:16.sp,
            fontWeight: FontWeight.w800,
            color:Colors.black,
            fontFamily: "Almarai")),
      ],
    );
  }
}
