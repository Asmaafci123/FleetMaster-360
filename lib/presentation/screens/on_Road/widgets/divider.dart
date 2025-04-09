import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TripInfoDivider extends StatelessWidget {
  final Color color;
  const TripInfoDivider({super.key,required this.color});

  @override
  Widget build(BuildContext context) {
    return  Container(
      color: color,
      height: 25.h,
      width: 1.w,
    );
  }
}
