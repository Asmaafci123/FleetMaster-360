import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/logic/home/home_cubit.dart';
import 'package:fms/logic/home/home_states.dart';
import 'package:fms/presentation/widgets/expiration_token_dialog.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../../core/constants/app_strings.dart';
import '../../../core/thems/app_colors.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../helper.dart';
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
  late HomeCubit homeCubit;


  @override
  void initState() {
    super.initState();
    homeCubit = context.read<HomeCubit>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      homeCubit.getNotifications();
    });
  }

  @override
  Widget build(BuildContext context) {

    var cubit = HomeCubit.get(context);
    return BlocConsumer<HomeCubit,HomeStates>(
      listener: (context, state) {
        if (state is GetNotificationsLoading) {
         loadingAlertDialog(context);
        }
        if (state is GetNotificationsSuccess) {
            Navigator.of(context).pop();
        }
        if (state is GetNotificationsFail) {
          Navigator.of(context).pop();
          if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
            showSessionExpiredDialog(
                context: context,
                onPressedOk: () {
                  logOut(context, false);
                });
          } else {
            showMessageDialog(
              context: context,
              isSucceeded: false,
              message: state.message,
              onPressedOk: () => Navigator.pop(context),
            );
          }
        }
      },
      builder: (context, state) {
        return Scaffold(
            backgroundColor: Colors.white,
            drawer:  const CustomDrawer(isAdmin: false,),
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(kToolbarHeight),
              child: Builder(
                builder: (context) =>
                    CustomAppBar(
                      title: 'الاشعارات',
                      onMenuPressed: () {
                        Scaffold.of(context).openDrawer();
                      },
                      onNotificationPressed: null,
                    ),
              ),
            ),
            body:cubit.notifications.isNotEmpty?
            ListView.separated(
                padding: EdgeInsets.all(10),
                itemCount: cubit.notifications.length,
                separatorBuilder: (context, index) =>
                    Divider(
                      endIndent: 20.w,
                      indent: 20.w,
                      thickness: 0.2,
                      color: AppColors.greyColor,
                    ),
                itemBuilder: (context, index) {
                  final notification = cubit.notifications[index];
                  return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: AppColors.mainColor,
                        child: Icon(Icons.call_received,
                            color: Colors.white, size: 30),
                      ),
                      title: Text(
                        notification.notificationTitle ?? "",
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
                            notification.notificationDescription ?? "",
                            style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                                fontFamily: "Almarai",
                                color: Colors.black),
                          ),
                          SizedBox(height: 5.h),
                          Text(
                            timeago.format(
                                notification.notificationTime!, locale: 'ar'),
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
                }):
            Container(
              padding:  EdgeInsets.symmetric(horizontal: 16.w),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset("assets/images/no_notifications.svg"),
                    SizedBox(height: 20.h),
                    Text(
                      'مفيش إشعارات دلوقتى.',
                      style: TextStyles.font22SemiBold(context),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'معندكش إشعارات دلوقتى. ارجع تاني كمان شوية وشوف لو في جديد.',
                      style: TextStyles.font18Medium(
                        context,
                      ).copyWith(color: const Color(0xff8F8F8F)),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
        );
      },
    );
  }
}
