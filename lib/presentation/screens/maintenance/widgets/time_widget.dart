import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/presentation/screens/maintenance/widgets/time_unit.dart';
class TimeWidget extends StatelessWidget {
  final int seconds;
  const TimeWidget({super.key,required this.seconds});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TimeUnit(value: seconds ~/ 3600,unit:  "ساعة",dividerFlag:  true),
        SizedBox(width: 16.w),
        TimeUnit(value: seconds% 3600 ~/ 60,unit:  "دقيقة",dividerFlag:  true),
        SizedBox(width: 16.w),
        TimeUnit(value: seconds % 60,unit:  "ثانية", dividerFlag: false),
      ],
    );
  }
}
