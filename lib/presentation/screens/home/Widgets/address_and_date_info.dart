import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/thems/app_colors.dart';
class AddressAndDateInfo extends StatelessWidget {
  final String date;
  final String address;
  const AddressAndDateInfo({super.key,required this.date,required this.address});

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Column(
        children: [
          Text(
            date,
            style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.greyColor,
                fontFamily: "Almarai"),
            maxLines: 3,
            textAlign: TextAlign.center,
          ),
          Text(
            address,
            style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                color: Colors.black,
                fontFamily: "Almarai"),
            maxLines: 3,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
