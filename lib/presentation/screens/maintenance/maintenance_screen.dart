import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/thems/app_colors.dart';
import '../on_Road/widgets/divider.dart';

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

  String _formatTime(int seconds) {
    int hours = seconds ~/ 3600;
    int minutes = (seconds % 3600) ~/ 60;
    int secs = seconds % 60;

    return "${hours.toString().padLeft(2, '0')} ساعة : "
        "${minutes.toString().padLeft(2, '0')} دقيقة : "
        "${secs.toString().padLeft(2, '0')} ثانية";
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

  String convertToArabicNumbers(int number) {
    final arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    return number.toString().split('').map((digit) {
      return arabicDigits[int.parse(digit)];
    }).join();
  }
  Widget _buildTimeUnit(int value, String unit, bool dividerFlag) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              convertToArabicNumbers(value).padLeft(2, '٠'),
              style: TextStyle(
                fontSize: 40.sp,
                fontWeight: FontWeight.bold,
                fontFamily: "Almarai",
                color: AppColors.mainColor,
              ),
            ),
            dividerFlag ? SizedBox(width: 16.w) : SizedBox(),
            dividerFlag
                ? TripInfoDivider(
                    color: AppColors.greyColor,
                  )
                : SizedBox(),
          ],
        ),
        Text(
          unit,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.normal,
            fontFamily: "Almarai",
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text("حالة الشاحنة",
            style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.mainColor,
                fontFamily: "Almarai")),
        actions: [
          IconButton(
            iconSize: 32.sp,
            padding: EdgeInsets.all(12.sp),
            icon: Icon(Icons.notifications_none_sharp,
                color: AppColors.mainColor),
            onPressed: () {
              // فتح الإعدادات
            },
          ),
        ],
        leading: IconButton(
          iconSize: 28.sp,
          padding: EdgeInsets.all(12.sp),
          icon: Icon(Icons.menu),
          onPressed: () {
            // Open drawer
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            Row(
              children: [
                Icon(Icons.build,color: AppColors.mainColor,size: 18.sp,),
                SizedBox(width: 5.w,),
                Text(
                  "الصيانة الدورية تضمن سلامتك وسلامة الشاحنة",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    fontFamily: "Almarai",
                    color: AppColors.mainColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildTimeUnit(_remainingTime ~/ 3600, "ساعة", true),
                SizedBox(width: 16.w),
                _buildTimeUnit((_remainingTime % 3600) ~/ 60, "دقيقة", true),
                SizedBox(width: 16.w),
                _buildTimeUnit(_remainingTime % 60, "ثانية", false),
              ],
            ),
            SizedBox(height: 20.h),
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation(getTimerColor()),
              strokeWidth: 8,
            ),

            SizedBox(height: 30.h),

            // Row(
            //   children: [
            //     Text(
            //       "اعطال الشاحنة",
            //       style: TextStyle(
            //         fontSize: 22.sp,
            //         fontWeight: FontWeight.bold,
            //         fontFamily: "Almarai",
            //         color:AppColors.mainColor,
            //       ),
            //     ),
            //     Spacer()
            //   ],
            // ),
            // SizedBox(height: 10.h),
            // Issues List
            // Expanded(
            //   child: ListView.builder(
            //     itemCount: truckIssues.length,
            //     itemBuilder: (context, index) {
            //       return Card(
            //         elevation: 4,
            //         child: Container(
            //           //margin: EdgeInsets.symmetric(vertical: 8),
            //           padding: EdgeInsets.all(16),
            //           decoration: BoxDecoration(
            //             // gradient: LinearGradient(
            //             //   colors: [
            //             //     truckIssues[index]['color'].withOpacity(0.8),
            //             //     truckIssues[index]['color'],
            //             //   ],
            //             // ),
            //             color: Colors.white,
            //             borderRadius: BorderRadius.circular(12),
            //             boxShadow: [
            //               BoxShadow(
            //                 color: Colors.black26,
            //                 blurRadius: 4,
            //                 offset: Offset(2, 2),
            //               ),
            //             ],
            //           ),
            //           child: Row(
            //             children: [
            //               Container(
            //                 padding: EdgeInsets.all(8),
            //                 decoration: BoxDecoration(
            //                   color: Colors.white,
            //                   shape: BoxShape.circle,
            //                 ),
            //                 child: Icon(Icons.warning, color: truckIssues[index]['color'], size: 30),
            //               ),
            //               SizedBox(width: 16),
            //               Expanded(
            //                 child: Column(
            //                   crossAxisAlignment: CrossAxisAlignment.start,
            //                   children: [
            //                     Text(
            //                       truckIssues[index]['title'],
            //                         style: TextStyle(
            //                             fontSize:14.sp,
            //                             fontWeight: FontWeight.w600,
            //                             color:Colors.black,
            //                             fontFamily: "Almarai")
            //                     ),
            //                     SizedBox(height: 4.h),
            //                     Text(
            //                       "مستوى الخطورة: ${truckIssues[index]['severity']}",
            //                         style: TextStyle(
            //                     fontSize:12.sp,
            //                         fontWeight: FontWeight.w400,
            //                         color:Colors.black,
            //                         fontFamily: "Almarai")
            //                     ),
            //                   ],
            //                 ),
            //               ),
            //             ],
            //           ),
            //         ),
            //       );
            //     },
            //   ),
            // ),

            Expanded(
                child: Image(
                    image: AssetImage("assets/images/maintenence_truck.jpg"))),
            SizedBox(height: 10),
            // Action Buttons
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
