import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/presentation/screens/truck_login/truck_login_screen.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import '../../../injection_container.dart';
import '../../../logic/truck_installations/truck_cubit.dart';
import '../../../logic/truck_installations/truck_states.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/main_button.dart';
import '../../widgets/truck_details_row.dart';

class TruckLogoutScreen extends StatelessWidget {
  static const routeName = 'TruckLogoutScreen';

  const TruckLogoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<TruckCubit>(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(
            title: "تفاصيل الشاحنة",
            onMenuPressed: () {},
            onNotificationPressed: null),
        body: Padding(
          padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),
          child: Column(
            children: [
              Card(
                elevation: 3,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(12.r),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16.0.w),
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      TruckDetailsRow(
                          iconData: Icons.local_shipping,
                          label: 'رقم الشاحنة',
                          value: AppConstants.installedTruck?.truckNumber ??
                              ""),
                      TruckDetailsRow(
                          iconData: Icons.check_circle,
                          label: 'الحالة',
                          value: AppConstants.installedTruck?.truckStatus ??
                              ""),
                      TruckDetailsRow(
                          iconData: Icons.access_time,
                          label: 'آخر فحص',
                          value: AppConstants.installedTruck?.truckLastCheck ??
                              ""),
                      TruckDetailsRow(
                          iconData: Icons.location_on,
                          label: 'الموقع',
                          value: AppConstants.installedTruck
                              ?.truckLastLocation ??
                              ""),
                    ],
                  ),
                ),
              ),
              Spacer(),
              BlocConsumer<TruckCubit, TruckStates>(
                listener: (context, state) {
                  if(state is LogoutTruckLoading)
                    {
                      loadingAlertDialog(context);
                    }
                  if(state is LogoutTruckSuccess)
                  {
                    Navigator.pushNamedAndRemoveUntil(context, TruckSelectionScreen.routeName,(Route<dynamic> route) => false,);
                  }
                },
                builder: (context, state) {
                  return MainButton(
                    title: "تسجيل خروج الشاحنة",
                    onPressed: () {
                      TruckCubit.get(context).logoutTruck();
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
