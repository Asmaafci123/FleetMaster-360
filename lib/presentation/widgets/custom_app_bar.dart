import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/thems/app_colors.dart';
import '../helper.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onMenuPressed;
  final VoidCallback? onNotificationPressed;
  final bool? logout;

  const CustomAppBar({
    super.key,
    required this.title,
    this.onMenuPressed,
    this.onNotificationPressed,
    this.logout,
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
      actions:
          [
            onNotificationPressed != null?  IconButton(
                iconSize: 32.sp,
                padding: EdgeInsets.all(12.sp),
                icon: Icon(Icons.notifications_none_sharp,
                    color: AppColors.mainColor),
                onPressed: onNotificationPressed,
              ):SizedBox(),
              logout==true?IconButton(
                iconSize: 28.sp,
                padding: EdgeInsets.all(12.sp),
                icon: Icon(Icons.logout,
                    color: AppColors.mainColor),
                onPressed: ()
                {
                  logOut(context,true);
                },
              ):SizedBox(),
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
