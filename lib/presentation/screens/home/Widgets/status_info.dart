import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class StatusInfo extends StatelessWidget {
  final String subTripStatus;
  const StatusInfo({super.key,required this.subTripStatus});

  Icon getTripStatusIcon(String status) {
    switch (status) {
      case "جاري النقل":
        return Icon(Icons.local_shipping, color: Colors.white, size: 16.sp);
      case "تم الوصول":
        return Icon(Icons.location_on,  color: Colors.white,  size: 16.sp);
      case "تم التسليم":
        return Icon(Icons.check_circle, color: Colors.white, size: 16.sp);
      case "جارٍ التنفيذ":
        return Icon(Icons.loop, color:Colors.white , size: 16.sp);
      case "يوجد تأخير":
        return Icon(Icons.warning, color: Colors.white, size: 16.sp);
      default:
        return Icon(Icons.help_outline, color: Colors.white, size: 16.sp);
    }
  }

  Color getTripStatusColor(String status) {
    switch (status) {
      case "لم يتم البدء بعد":
        return Colors.blue.shade300;
      case "جاى النقل":
        return Colors.green.shade300;
      case "تم التسليم":
        return Colors.teal.shade400;
      default:
        return Colors.grey.shade400; // لون افتراضي للحالات غير المحددة
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: getTripStatusColor(subTripStatus),// خلفية بلون مميز
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [  // إضافة ظل لتمييزه
          BoxShadow(
            color: getTripStatusColor("يوجد تأخير").withOpacity(0.5),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 6.w),
        child: Row(
          children: [
            getTripStatusIcon(subTripStatus),
            SizedBox(width: 5.w),
            Text(
             subTripStatus,
              style: TextStyle(
                fontSize: 13.sp, // حجم خط أكبر
                fontWeight: FontWeight.bold, // خط عريض
                color: Colors.white, // لون نص مميز
                fontFamily: "Almarai",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
