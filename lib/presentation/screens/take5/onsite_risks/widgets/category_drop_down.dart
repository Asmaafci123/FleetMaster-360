import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/thems/app_colors.dart';
class CategoryDropDown extends StatelessWidget {

  final String?hint;
  final String?value;
  final List<String>? items;
  final Function(String?) onChanged;
  const CategoryDropDown({super.key,required this.hint,required this.value,required this.items,required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 4.0.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: AppColors.mainColor, width: 1.0),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          hint: Text(
            hint??"",
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.greyColor,
              fontFamily: "Almarai",
            ),
          ),
          value: value,
          dropdownColor: Colors.white,
          items: items?.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w400, fontFamily: "Almarai"),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
