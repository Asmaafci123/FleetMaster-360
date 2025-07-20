import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/presentation/screens/maintenance/widgets/time_unit.dart';

class CustomTimer extends StatelessWidget {
  final Duration elapsedTimeOperation;

  const CustomTimer({super.key, required this.elapsedTimeOperation});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TimeUnit(
          value: elapsedTimeOperation.inHours,
          unit: "ساعة",
          dividerFlag: true,
        ),
        SizedBox(width: 16.w),
        TimeUnit(
          value: elapsedTimeOperation.inMinutes % 60,
          unit: "دقيقة",
          dividerFlag: true,
        ),
        SizedBox(width: 16.w),
        TimeUnit(
          value: elapsedTimeOperation.inSeconds % 60,
          unit: "ثانية",
          dividerFlag: false,
        ),
      ],
    );
  }
}
