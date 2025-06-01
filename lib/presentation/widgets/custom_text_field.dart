import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/thems/app_colors.dart';

class MyTextFormField extends StatelessWidget {
  final String label;
  final String? errorText;
  final TextEditingController? controller;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? suffixOnPressed;
  final int? maxLines;
  final bool obscureText;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;

  const MyTextFormField({
    super.key,
    required this.label,
    this.errorText,
    this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.suffixOnPressed,
    this.maxLines = 1,
    this.obscureText = false,
    this.keyboardType,
    this.validator,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      child: TextFormField(
          style: TextStyle(
              fontWeight: FontWeight.w300,
              fontSize: 14.sp,
              color: Colors.grey[600],
              fontFamily: "Almarai"),
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          validator: validator,
          inputFormatters: inputFormatters,
          obscureText: obscureText,
          decoration: InputDecoration(
            alignLabelWithHint: true,
            errorText: errorText,
            labelText: label.tr(),
            labelStyle: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14.sp,
                color: Colors.grey[600],
                fontFamily: "Almarai"),
            // prefixIconConstraints: BoxConstraints(maxWidth: 50,maxHeight: 50),
            prefixIcon: Icon(
              prefixIcon,
              size: 24.r,
              color: Colors.grey[500],
            ),
            suffixIcon: suffixIcon != null
                ? Material(
                    color: Colors.transparent,
                    type: MaterialType.circle,
                    clipBehavior: Clip.antiAlias,
                    elevation: 0,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: suffixOnPressed,
                      iconSize: 24.r,
                      icon: Icon(suffixIcon, color: Colors.grey[500]),
                    ),
                  )
                : null,
            errorStyle: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 12.sp,
                color: AppColors.redColor,
                fontFamily: "Almarai"),
            isDense: true,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: Colors.grey[400]!, width: 1.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: AppColors.mainColor, width: 2.0),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: Colors.red),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
            ),
            contentPadding:
                EdgeInsets.symmetric(vertical: 16.h, horizontal: 12.w),
          )),
    );
  }
}
