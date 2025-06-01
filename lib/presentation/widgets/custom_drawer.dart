import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/presentation/helper.dart';
import 'package:fms/presentation/screens/home/home_screen.dart';
import 'package:fms/presentation/screens/terms_and_conditions/terms_and_conditions_screen.dart';

import '../../core/thems/app_colors.dart';
import '../screens/notification/notification_screen.dart';

class CustomDrawer extends StatelessWidget {
  final bool? isAdmin;
  const CustomDrawer({super.key, this.isAdmin});

  @override
  Widget build(BuildContext context) {
    String? currentRoute = ModalRoute.of(context)?.settings.name;
    return Drawer(
      width: 250.w,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: AppColors.mainColor),
              accountName: Padding(
                padding: EdgeInsets.only(top: 5.h),
                child: Text(
                  AppConstants.userModel?.userName ?? "",
                  style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: "Almarai"),
                ),
              ),
              accountEmail: Text(
                AppConstants.userModel?.userPhoneNumber ?? "",
                style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    fontFamily: "Almarai"),
              ),
              currentAccountPicture: Padding(
                padding: EdgeInsets.only(bottom: 5.h),
                child: CircleAvatar(
                  radius: 35.r,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 32.r,
                    backgroundImage: AssetImage("assets/images/profile.png"),
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  isAdmin != true
                      ? _buildListTile(
                          icon: Icons.home_outlined,
                          text: "الصفحة الرئيسية",
                          color: AppColors.mainColor,
                          onTap: () {
                            Navigator.pop(context);
                            if(currentRoute!=TripsScreen.routeName)
                              {
                                Navigator.of(context).pushNamed(TripsScreen.routeName);
                              }
                          },
                        )
                      : SizedBox(),
                  _buildListTile(
                    icon: Icons.support_agent,
                    text: "الدعم الفني والمساعدة",
                    color: AppColors.mainColor,
                    onTap: () {},
                  ),
                  isAdmin != true ? Divider(thickness: 1.2) : SizedBox(),
                  isAdmin != true
                      ? _buildExpansionTile(
                          icon: Icons.build,
                          text: "الصيانة",
                          color: Colors.orange.shade700,
                          children: [
                            _buildListTile(
                              icon: Icons.report_problem,
                              text: "إبلاغ عن عطل",
                              color: Colors.red.shade700,
                              onTap: () {},
                            ),
                            _buildListTile(
                              icon: Icons.info_outline,
                              text: "إرشادات الصيانة",
                              color: Colors.green.shade700,
                              onTap: () {},
                            ),
                          ],
                        )
                      : SizedBox(),
                  isAdmin != true ? Divider(thickness: 1.2) : SizedBox(),
                  isAdmin != true
                      ? _buildExpansionTile(
                          icon: Icons.directions_car,
                          text: "الرحلة الحالية",
                          color: Colors.teal.shade700,
                          children: [
                            _buildListTile(
                              icon: Icons.cancel,
                              text: "إلغاء الرحلة",
                              color: Colors.red.shade700,
                              onTap: () {},
                            ),
                            _buildListTile(
                              icon: Icons.swap_horiz,
                              text: "تحويل الرحلة",
                              color: AppColors.mainColor,
                              onTap: () {},
                            ),
                          ],
                        )
                      : SizedBox(),
                  isAdmin != true ? Divider(thickness: 1.2) : SizedBox(),
                  _buildListTile(
                    icon: Icons.notifications_none_sharp,
                    text: "الاشعارات",
                    color: Colors.grey.shade800,
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.of(context).pushNamed(NotificationScreen.routeName);
                    },
                  ),
                  _buildListTile(
                    icon: Icons.article,
                    text: "الأحكام والشروط",
                    color: Colors.grey.shade800,
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.of(context).pushNamed(
                          TermsAndConditionsScreen.routeName,
                          arguments: {
                            'navigationFrom': true,
                            'isAdmin': false,
                          });
                    },
                  ),
                ],
              ),
            ),
            Divider(thickness: 1.2),
            _buildListTile(
              icon: Icons.logout,
              text: "تسجيل الخروج",
              color: AppColors.redColor,
              onTap: () {
                Navigator.pop(context);
                logOut(context, false);
              },
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }

  Widget _buildListTile({
    required IconData icon,
    required String text,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 4,
              spreadRadius: 1,
            ),
          ],
        ),
        padding: EdgeInsets.all(8.w),
        child: Icon(icon, color: color, size: 22.sp),
      ),
      title: Text(
        text,
        style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: Colors.black,
            fontFamily: "Almarai"),
      ),
      onTap: onTap,
      splashColor: Colors.grey.shade300,
    );
  }

  Widget _buildExpansionTile({
    required IconData icon,
    required String text,
    required Color color,
    required List<Widget> children,
  }) {
    return ExpansionTile(
      leading: Icon(icon, color: color, size: 24.sp),
      title: Text(
        text,
        style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: Colors.black,
            fontFamily: "Almarai"),
      ),
      children: children,
      tilePadding: EdgeInsets.symmetric(horizontal: 16.w),
      childrenPadding: EdgeInsets.only(left: 20.w),
    );
  }
}
