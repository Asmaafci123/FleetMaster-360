import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/logic/home/home_cubit.dart';
import '../../../core/thems/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../helper.dart';
import '../screens/notification/notification_screen.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onMenuPressed;
  final VoidCallback? onNotificationPressed;
  final bool? logout;
  final int? notificationCount;

  const CustomAppBar({
    super.key,
    required this.title,
    this.onMenuPressed,
    this.onNotificationPressed,
    this.logout,
    this.notificationCount,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      centerTitle: true,
      title: Text(
        title,
        style: TextStyle(
          fontSize: 20.sp,
          fontWeight: FontWeight.w800,
          color: AppColors.mainColor,
          fontFamily: "Almarai",
        ),
      ),
      actions: [
        onNotificationPressed != null
            ?
            Stack(
                children: [
                  IconButton(
                    iconSize: 32.sp,
                    padding: EdgeInsets.all(12.sp),
                    icon: Icon(Icons.notifications_none_sharp,
                        color: AppColors.mainColor),
                    onPressed: () {
                      Navigator.of(context)
                          .pushNamed(NotificationScreen.routeName);
                    },
                  ),
                  if ( AppConstants.userUnSeenNotificationCount > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 4.w, vertical: 4.w),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        constraints: BoxConstraints(
                          minWidth: 20.w,
                          minHeight: 20.w,
                        ),
                        child: Text(
                          '${ AppConstants.userUnSeenNotificationCount}',
                          style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              fontFamily: "Almarai",
                              height: 2),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              )
            : SizedBox(),
        logout == true
            ? IconButton(
                iconSize: 28.sp,
                padding: EdgeInsets.all(12.sp),
                icon: Icon(Icons.logout, color: AppColors.mainColor),
                onPressed: () {
                  logOut(context, true);
                },
              )
            : SizedBox(),
      ],
      leading: onMenuPressed != null
          ? IconButton(
              iconSize: 28.sp,
              padding: EdgeInsets.all(12.sp),
              icon: Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            )
          : SizedBox(),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
