import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/presentation/screens/maintenance/widgets/time_unit.dart';
import 'package:fms/presentation/screens/maintenance/widgets/truck_issues.dart';
import '../../../core/thems/app_colors.dart';
import '../../widgets/custom_app_bar.dart';
class CarInspectionScreen extends StatefulWidget {
  static const routeName = 'CarInspectionScreen';
  @override
  _CarInspectionScreenState createState() => _CarInspectionScreenState();
}

class _CarInspectionScreenState extends State<CarInspectionScreen> {
  int _remainingTime = 300;
  late Timer _timer;

  List<Map<String, dynamic>> truckIssues = [
    {
      "title": "ضغط الإطارات منخفض",
      "severity": "متوسط",
      "color": Colors.orange
    },
    {
      "title": "زيت المحرك يحتاج تبديل",
      "severity": "خطير",
      "color": Colors.red
    },
    {
      "title": "نظام المكابح يحتاج فحص",
      "severity": "حرج",
      "color": Colors.redAccent
    },
    {"title": "بطارية ضعيفة", "severity": "متوسط", "color": Colors.orange},
  ];

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_remainingTime > 0) {
        setState(() {
          _remainingTime--;
        });
      } else {
        _timer.cancel();
      }
    });
  }
  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  final elapsedTime = 1000;
  Color getTimerColor() {
    if (elapsedTime < 300) return Colors.green; // أقل من 5 دقائق
    if (elapsedTime < 900) return Colors.orange; // أقل من 15 دقيقة
    return Colors.red; // أكثر من 15 دقيقة
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar:CustomAppBar(title:"حالة الشاحنة",onMenuPressed:(){},onNotificationPressed:(){}),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            // Row(
            //   children: [
            //     Icon(Icons.build,color: AppColors.mainColor,size: 18.sp,),
            //     SizedBox(width: 5.w,),
            //     Text(
            //       "الصيانة الدورية تضمن سلامتك وسلامة الشاحنة",
            //       style: TextStyle(
            //         fontSize: 16.sp,
            //         fontWeight: FontWeight.w700,
            //         fontFamily: "Almarai",
            //         color: AppColors.mainColor,
            //       ),
            //     ),
            //   ],
            // ),
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TimeUnit(value:_remainingTime ~/ 3600,unit:  "ساعة",dividerFlag:  true),
                SizedBox(width: 16.w),
                TimeUnit(value:_remainingTime % 3600 ~/ 60,unit:  "دقيقة",dividerFlag:  true),
                SizedBox(width: 16.w),
                TimeUnit(value:_remainingTime % 60,unit:  "ثانية", dividerFlag: false),
              ],
            ),
            SizedBox(height: 20.h),
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation(getTimerColor()),
              strokeWidth: 8,
            ),

            SizedBox(height: 30.h),

            Row(
              children: [
                Text(
                  "اعطال الشاحنة",
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: "Almarai",
                    color:AppColors.mainColor,
                  ),
                ),
                Spacer()
              ],
            ),
            SizedBox(height: 10.h),

            Expanded(
              child: TruckIssues(truckIssues: truckIssues,),
            ),
            //
            // Expanded(
            //     child: Image(
            //         image: AssetImage("assets/images/maintenence_truck.jpg"))),
            // SizedBox(height: 10),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                foregroundColor:
                    Colors.pinkAccent, //change background color of button
                backgroundColor:
                    AppColors.mainColor, //change text color of button
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.r),
                ),
                elevation: 10.0,
              ),
              onPressed: () {},
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                child: Text("تحديث البيانات",
                    style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        fontFamily: "Almarai")),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
