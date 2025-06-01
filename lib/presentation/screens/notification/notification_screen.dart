import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/thems/app_colors.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_drawer.dart';

class NotificationItem {
  final IconData icon;
  final String title;
  final String description;
  final String time;
  final Color color;

  NotificationItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.time,
    required this.color,
  });
}

class NotificationScreen extends StatefulWidget {
  static const routeName = 'NotificationScreen';
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    final List<NotificationItem> notifications = [
      NotificationItem(
          icon: Icons
              .call_received,
          title: "الانتهاء من صيانة الاعطال",
          description: "تم تسليم الشاحنة للجراج",
          time: "قبل 5 دقائق",
          color: Colors.white),
      NotificationItem(
          icon: Icons
              .call_received,
          title: "الانتهاء من صيانة الاعطال",
          description: "تم تسليم الشاحنة للجراج",
          time: "قبل 5 دقائق",
          color: Colors.white),
      NotificationItem(
          icon: Icons
              .call_received,
          title: "الانتهاء من صيانة الاعطال",
          description: "تم تسليم الشاحنة للجراج",
          time: "قبل 5 دقائق",
          color: Colors.white),

    ];

    return Scaffold(
        backgroundColor: Colors.white,
        drawer: CustomDrawer(),
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(kToolbarHeight),
          child: Builder(
            builder: (context) => CustomAppBar(
              title: 'الاشعارات',
              onMenuPressed: () {
                Scaffold.of(context).openDrawer();
              },
              onNotificationPressed: null,
            ),
          ),
        ),
        body: ListView.separated(
            padding: EdgeInsets.all(10),
            itemCount: notifications.length,
            separatorBuilder: (context, index) => Divider(
              endIndent: 20.w,
              indent: 20.w,
              thickness: 0.2,
              color: AppColors.greyColor,
            ),
            itemBuilder: (context, index) {
              final notification = notifications[index];
              return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.mainColor,
                    child: Icon(notification.icon,
                        color: notification.color, size: 30),
                  ),
                  title: Text(
                    notification.title,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Almarai",
                      color: AppColors.mainColor,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 5.h),
                      Text(
                        notification.description,
                        style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            fontFamily: "Almarai",
                            color: Colors.black),
                      ),
                      SizedBox(height: 5.h),
                      Text(
                        notification.time,
                        style: TextStyle(
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w600,
                            fontFamily: "Almarai",
                            color: Colors.grey),
                      ),
                    ],
                  ),
                  // trailing: Icon(Icons.arrow_forward_ios, size: 18),
                  onTap: () {
                    // تنفيذ إجراء عند الضغط على الإشعار
                  });
            }));
  }
}
