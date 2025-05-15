import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
class TripInfoItem extends StatelessWidget {
  final String title;
  final String value;
  const TripInfoItem({super.key,required this.value,required this.title});

  @override
  Widget build(BuildContext context) {
    return  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(title,style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
           // color: Colors.white,
            color: Color(0xFF9d9d9d),
            fontFamily: "Almarai"),),
        SizedBox(
          height: 4.h,
        ),
        Text(value,style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
            color:Colors.white,
            fontFamily: "Almarai"),),
      ],
    );
  }
}
