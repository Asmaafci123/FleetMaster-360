import 'package:flutter/material.dart';
import 'package:fms/logic/home/home_cubit.dart';
import 'package:fms/presentation/screens/selected_sub_trip/widgets/subtrip_details_view_body.dart';
import '../../../core/constants/app_constants.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_drawer.dart';
import '../notification/notification_screen.dart';

class TripDetailsPage extends StatefulWidget {
  final int tripId;
  static const routeName = 'TripDetailsPage';
  const TripDetailsPage({super.key, required this.tripId});

  @override
  State<TripDetailsPage> createState() => _TripDetailsPageState();
}

class _TripDetailsPageState extends State<TripDetailsPage> {

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        HomeCubit.get(context).getTrips();
        return true;
      },
      child: Scaffold(
          backgroundColor: Colors.white,
          drawer: const CustomDrawer(
            isAdmin: false,
          ),
          appBar: CustomAppBar(
            title: "تفاصيل الرحلة",
            onMenuPressed: () {
              Scaffold.of(context).openDrawer();
            },
            onNotificationPressed: () {
              Navigator.of(context).pushNamed(NotificationScreen.routeName);
            },
            notificationCount: AppConstants.userUnSeenNotificationCount,
          ),
          body: SubTripDetailsViewBody(tripId: widget.tripId,)
      ),
    );
  }
}