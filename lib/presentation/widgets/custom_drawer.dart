import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/data/data_sources/local_data_source.dart';
import 'package:fms/data/data_sources/secure_storage.dart';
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
              decoration: const BoxDecoration(color: AppColors.primaryColor),
              accountName: Padding(
                padding: EdgeInsets.only(top: 5.h),
                child: Text(AppConstants.userModel?.userName ?? "",
                    style: TextStyles.font20Bold(
                      context,
                    ).copyWith(color: AppColors.white)),
              ),
              accountEmail: Text(AppConstants.userModel?.userPhoneNumber ?? "",
                  style: TextStyles.font18Medium(
                    context,
                  ).copyWith(color: AppColors.white)),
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
                          context: context,
                          icon: Icons.home_outlined,
                          text: "الصفحة الرئيسية",
                          color: AppColors.mainColor,
                          onTap: () {
                            Navigator.pop(context);
                            if (currentRoute != TripsScreen.routeName) {
                              Navigator.of(context)
                                  .pushNamed(TripsScreen.routeName);
                            }
                          },
                        )
                      : SizedBox(),
                  _buildListTile(
                    context: context,
                    icon: Icons.support_agent,
                    text: "الدعم الفني والمساعدة",
                    color: AppColors.mainColor,
                    onTap: () {},
                  ),
                  isAdmin != true ? Divider(thickness: 1.2.h) : SizedBox(),
                  isAdmin != true
                      ? _buildExpansionTile(
                          context: context,
                          icon: Icons.build,
                          text: "الصيانة",
                          color: Colors.orange.shade700,
                          children: [
                            _buildListTile(
                              context: context,
                              icon: Icons.report_problem,
                              text: "إبلاغ عن عطل",
                              color: Colors.red.shade700,
                              onTap: () {},
                            ),
                            _buildListTile(
                              context: context,
                              icon: Icons.info_outline,
                              text: "إرشادات الصيانة",
                              color: Colors.green.shade700,
                              onTap: () {},
                            ),
                          ],
                        )
                      : SizedBox(),
                  isAdmin != true
                      ? Divider(thickness: 1.2.h)
                      : const SizedBox(),
                  isAdmin != true
                      ? _buildExpansionTile(
                          context: context,
                          icon: Icons.directions_car,
                          text: "الرحلة الحالية",
                          color: Colors.teal.shade700,
                          children: [
                            _buildListTile(
                              context: context,
                              icon: Icons.cancel,
                              text: "إلغاء الرحلة",
                              color: Colors.red.shade700,
                              onTap: () {},
                            ),
                            _buildListTile(
                              context: context,
                              icon: Icons.swap_horiz,
                              text: "تحويل الرحلة",
                              color: AppColors.mainColor,
                              onTap: () {},
                            ),
                          ],
                        )
                      : SizedBox(),
                  isAdmin != true ? Divider(thickness: 1.2.h) : SizedBox(),
                  _buildListTile(
                    context: context,
                    icon: Icons.notifications_none_sharp,
                    text: "الاشعارات",
                    color: Colors.grey.shade800,
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.of(context)
                          .pushNamed(NotificationScreen.routeName);
                    },
                  ),
                  _buildListTile(
                    context: context,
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
            Divider(thickness: 1.2.h),
            _buildListTile(
              context: context,
              icon: Icons.logout,
              text: "تسجيل الخروج",
              color: AppColors.redColor,
              onTap: () async {
          //      Navigator.pop(context);
                LocalDataSource localDataSource = LocalDataSourceImpl();
                String? screen=localDataSource.getTake5Step();
                print(AppConstants.stopModel);
                if(AppConstants.stopModel!=null)
                  {
                    Navigator.pop(context);
                    showCannotLogoutDialog(context,"لا يمكنك تسجيل الخروج قبل إكمال المهمة التي بدأت بها.\nمن فضلك أتمم المهمة أولاً لضمان سير العمل بشكل صحيح.",
                    );
                  }
                else if(screen!=null)
                  {
                    Navigator.pop(context);
                    showCannotLogoutDialog(context,   "لا يمكنك تسجيل الخروج قبل إكمال نموذج Take 5.\nسلامتك أولاً، من فضلك أتمم الخطوات المطلوبة.",);
                  }
                else
                  {
                    String? fuelScreen = localDataSource.getFuelScreen();
                    final secureStorage = SecureStorageImpl();
                    final startTimeString = await secureStorage
                        .readSecureData('plant maintenance start time');
                    AppConstants.plantMaintenanceStartTime = startTimeString != null
                        ? DateTime.tryParse(startTimeString)
                        : null;
                    if (fuelScreen != null ||
                        AppConstants.plantMaintenanceStartTime != null) {
                      logOutFuelMaintenance(context, isAdmin ?? true,
                          shouldShowDialog: true);
                    } else {
                      logOut(context, isAdmin ?? true, shouldShowDialog: true);
                    }
                  }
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
    required BuildContext context,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        decoration: BoxDecoration(
          color: AppColors.primaryColor.withOpacity(0.15),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 3,
              spreadRadius: 1,
            ),
          ],
        ),
        padding: EdgeInsets.all(8.w),
        child: Icon(icon, color: color, size: 22.sp),
      ),
      title: Text(
        text,
        style: TextStyles.font18Medium(context).copyWith(
          color: AppColors.primaryDark,
        ),
      ),
      onTap: onTap,
      splashColor: AppColors.primaryColor.withOpacity(0.1),
    );
  }


  Widget _buildExpansionTile({
    required IconData icon,
    required String text,
    required Color color,
    required BuildContext context,
    required List<Widget> children,
  }) {
    return ExpansionTile(
      leading: Icon(icon, color: color, size: 24.sp),
      title: Text(text,
          style: TextStyles.font18Medium(
            context,
          ).copyWith(color: AppColors.primaryDark)),
      tilePadding: EdgeInsets.symmetric(horizontal: 16.w),
      childrenPadding: EdgeInsets.only(left: 20.w),
      children: children,
    );
  }
}
