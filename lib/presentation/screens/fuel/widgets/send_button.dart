import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/thems/app_colors.dart';
class SendButton extends StatelessWidget {
  final void Function()? onPressed;
  const SendButton({super.key,required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return   ElevatedButton(
      onPressed: onPressed,
      child: Text("حفظ البيانات", style: TextStyle(fontSize: 16.sp,fontFamily: "Almarai",color: Colors.white,fontWeight: FontWeight.w600)),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.mainColor,
        padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 12.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
