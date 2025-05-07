import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
class Destination extends StatelessWidget {
  const Destination({super.key});

  @override
  Widget build(BuildContext context) {
    return  Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Icon(Icons.location_on_outlined,color: Colors.white,size: 24.sp,),
        SizedBox(width: 5.w,),
        AppConstants.plant==null?
        Text(AppConstants.currentSubTrip?.toAddress??"",style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            fontFamily: "Almarai"),):
        Text(AppConstants.plant?.address??"",style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            fontFamily: "Almarai"),),
      ],
    );
  }
}
