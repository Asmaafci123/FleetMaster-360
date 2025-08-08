import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/presentation/screens/notification/notification_screen.dart';
class CustomHomeAppBar extends StatelessWidget implements PreferredSizeWidget{
  const CustomHomeAppBar({super.key});
  @override
  Size get preferredSize => Size.fromHeight(60.h);
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      centerTitle: true,
      title: Image(
        image: const AssetImage(
          "assets/app_icon/app_icon_8.png",
        ),
        height: 80.h,
        width: 80.h,
        fit: BoxFit.fill,
      ),
      actions: [
        Stack(
          children: [
            IconButton(
              iconSize: 32.sp,
              padding: EdgeInsets.all(12.sp),
              icon: const Icon(Icons.notifications_none_sharp,
                  color: AppColors.primaryDark),
              onPressed: () {
                Navigator.of(context)
                    .pushNamed(NotificationScreen.routeName);
              },
            ),
            if ( AppConstants.userUnSeenNotificationCount> 0)
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 4.w,vertical: 4.w),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  constraints: BoxConstraints(
                    minWidth: 20.w,
                    minHeight: 20.w,
                  ),
                  child: Text(
                    '${ AppConstants.userUnSeenNotificationCount}',
                    style: TextStyles.font18Medium(
                      context,
                    ).copyWith(color: AppColors.whiteColor),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        )
      ],
      leading: Builder(builder: (context) {
        return IconButton(
          iconSize: 28.sp,
          padding: EdgeInsets.all(12.sp),
          icon: const Icon(Icons.menu,color: AppColors.primaryDark,),
          onPressed: () {
            Scaffold.of(context).openDrawer();
          },
        );
      }),
    );
  }
}
