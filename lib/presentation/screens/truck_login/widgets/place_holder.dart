import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class PlaceHolder extends StatelessWidget {
  const PlaceHolder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(Icons.local_shipping,
            size: 80.sp, color: Colors.grey[400]), // أيقونة تعبيرية
        SizedBox(height: 10.h),
        Text(
          "لم يتم اختيار شاحنة بعد",
          style: TextStyle(
            fontSize: 18.sp,
            color: Colors.grey[600],
            fontFamily: "Almarai",
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
