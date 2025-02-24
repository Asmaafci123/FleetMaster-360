import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/constants/app_assets.dart';
import '../../core/thems/app_colors.dart';
class MainButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String title;
  final Color? backgroundColor;
  const MainButton({Key? key,this.onPressed,required this.title,this.backgroundColor}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: double.infinity,
        height: 50.h,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor??AppColors.mainColor,
            shape: RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(8.r)),
          ),
          onPressed:onPressed,
          child:  Text(title, style:TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              fontFamily: "Almarai")
    ))
      ),
    );
  }
}
