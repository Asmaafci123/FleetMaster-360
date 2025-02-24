import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class DistanceTimeTrip extends StatelessWidget {
  final String title;
  final String value;
  const DistanceTimeTrip({super.key,required this.value,required this.title});

  @override
  Widget build(BuildContext context) {
    return  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.normal,
            color: Colors.white,
            fontFamily: "Almarai"),),
        SizedBox(
          height: 4,
        ),
        Text(value,style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            fontFamily: "Almarai"),),

      ],
    );
  }
}
