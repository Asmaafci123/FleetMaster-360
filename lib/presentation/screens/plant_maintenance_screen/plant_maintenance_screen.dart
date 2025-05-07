import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/presentation/screens/notification/notification_screen.dart';

import '../../../core/constants/app_constants.dart';
import '../../../data/models/truck_model/truck_model.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_drawer.dart';
import '../maintenance/widgets/time_widget.dart';

class PlantMaintenanceScreen extends StatefulWidget {
  static const routeName = 'PlantMaintenanceScreen';
  const PlantMaintenanceScreen({super.key});

  @override
  State<PlantMaintenanceScreen> createState() => _PlantMaintenanceScreenState();
}

class _PlantMaintenanceScreenState extends State<PlantMaintenanceScreen> {
  bool inMaintenance = true;
  late Timer _timer;
  int _seconds = 0;
  bool isReplaced = false;
  String? newTruckId;
  TruckModel? replacedTruck;
  Timer? _pingTimer;
  @override
  void initState() {
    super.initState();
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   TruckFaultsCubit.get(context).getTruckFaults();
    // });
    startTimer();
  }

  void startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (inMaintenance) {
        setState(() {
          _seconds++;
        });
      } else {
        timer.cancel();
      }
    });
  }

  void loadStartTime() async {
    if (AppConstants.maintenanceStartDateTime != null) {
      final now = DateTime.now();
      final difference =
          now.difference(AppConstants.maintenanceStartDateTime!).inSeconds;
      setState(() {
        _seconds = difference;
      });
    }
    startTimer();
  }

  void stopTimer() {
    _timer.cancel();
  }

  @override
  void dispose() {
    stopTimer();
    super.dispose();
  }

  final elapsedTime = 1000;
  Color getTimerColor() {
    if (elapsedTime < 300) return Colors.green; // أقل من 5 دقائق
    if (elapsedTime < 900) return Colors.orange; // أقل من 15 دقيقة
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      drawer: CustomDrawer(),
      appBar: CustomAppBar(
          title: "حالة الشاحنة",
          onMenuPressed: () {},
          onNotificationPressed: () {
            Navigator.of(context).pushReplacementNamed(NotificationScreen.routeName);
          }),
      body: Column(
        children: [
          SizedBox(height: 10.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              children: [
                Icon(
                  Icons.handyman,
                  color: AppColors.mainColor,
                  size: 20.sp,
                ),
                SizedBox(width: 5.w),
                Text(
                  "الصيانه الدوريه تضمن سلامتك وسلامة الشاحنة",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    fontFamily: "Almarai",
                    color: AppColors.mainColor,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h),
          TimeWidget(
            seconds: _seconds,
          ),
          SizedBox(height: 40.h),
          Image.asset("assets/images/maintenence_truck.jpg"),
          Spacer(),
          ElevatedButton(
            onPressed: () {},
            child: Text(
              "تحديث البيانات",
              style: TextStyle(
                fontSize: 16.sp,
                fontFamily: "Almarai",
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.mainColor,
              elevation: 6, // 🔷 هنا تم إضافة الارتفاع
              padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 12.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}
