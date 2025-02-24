import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
class TripNumber extends StatelessWidget {
  const TripNumber({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("عدد الرحلات",style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.normal,
            color: Colors.orange[300],
            fontFamily: "Almarai"),),
        SizedBox(
          height: 4,
        ),
        Text("3",style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
            color: Colors.orange[300],
            fontFamily: "Almarai"),),
      ],
    );
  }
}
