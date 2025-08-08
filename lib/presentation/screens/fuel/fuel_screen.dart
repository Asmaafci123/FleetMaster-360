import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/data/data_sources/local_data_source.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_cubit.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_states.dart';
import 'package:fms/logic/on_road/on_road_state.dart';
import 'package:fms/presentation/listeners/conver_trip_listener.dart';
import 'package:fms/presentation/screens/fuel/widgets/custom_fuel_form.dart';
import 'package:fms/presentation/screens/fuel/widgets/send_button.dart';
import 'package:fms/presentation/screens/plant_maintenance_screen/plant_maintenance_screen.dart';
import 'package:fms/presentation/widgets/custom_drawer.dart';
import 'package:fms/presentation/widgets/expiration_token_dialog.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import '../../../core/constants/app_strings.dart';
import '../../../logic/on_road/on_road_cubit.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../helper.dart';
import '../../widgets/custom_app_bar.dart';
import '../notification/notification_screen.dart';

class FuelScreen extends StatefulWidget {
  static const routeName = 'FuelScreen';
  const FuelScreen({super.key});

  @override
  State<FuelScreen> createState() => _FuelScreenState();
}

class _FuelScreenState extends State<FuelScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      LocalDataSource localDataSource = LocalDataSourceImpl();
      localDataSource.clearPlantLocation();
      OnRoadCubit.get(context).getFuelData();
    });
  }

  @override
  void dispose() {
    LocalDataSource localDataSource = LocalDataSourceImpl();
    localDataSource.clearFuelScreen();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ConfirmConvertTripCubit, ConfirmConvertTripStates>(
      listener: confirmConvertTripListener,
      builder: (context, state) {
        return BlocConsumer<OnRoadCubit, OnRoadStates>(
          listener: (context, state) {
            if (state is GetFuelDataLoading) {
              loadingAlertDialog(context);
            }
            if (state is GetFuelDataSuccess) {
              if (Navigator.canPop(context)) Navigator.pop(context);
            }
            if (state is GetFuelDataFail) {
              if (Navigator.canPop(context)) Navigator.pop(context);
              if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
                showSessionExpiredDialog(
                    context: context,
                    onPressedOk: () {
                      logOutFuelMaintenance(context, false);
                    });
              } else {
                showMessageDialog(
                  context: context,
                  isSucceeded: false,
                  message: state.message,
                  //onPressedOk: () => Navigator.pop(context),
                );
              }
            }
            if (state is SendFuelDataLoading) {
              loadingAlertDialog(context);
            }
            if (state is SendFuelDataSuccess) {
              if (Navigator.canPop(context)) Navigator.pop(context);
              Navigator.of(context)
                  .pushReplacementNamed(PlantMaintenanceScreen.routeName);
            }
            if (state is SendFuelDataFail) {
              if (Navigator.canPop(context)) Navigator.pop(context);
              if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
                showSessionExpiredDialog(
                    context: context,
                    onPressedOk: () {
                      logOutFuelMaintenance(context, false);
                    });
              } else {
                showMessageDialog(
                  context: context,
                  isSucceeded: false,
                  message: state.message,
                  //onPressedOk: () => Navigator.pop(context),
                );
              }
            }
          },
          builder: (context, state) {
            final cubit = OnRoadCubit.get(context);
            return Scaffold(
              backgroundColor: Colors.white,
              drawer: const CustomDrawer(
                isAdmin: false,
              ),
              appBar: CustomAppBar(
                title: "تعبئة بيانات الوقود",
                onMenuPressed: () {},
                onNotificationPressed: () {
                  Navigator.of(context)
                      .pushReplacementNamed(NotificationScreen.routeName);
                },
              ),
              body: SingleChildScrollView(
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 🔵 رسالة توضيحية
                      Card(
                        color: Colors.blue.shade50,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(color: Colors.blue.shade100),
                        ),
                        elevation: 0,
                        child: Padding(
                          padding: EdgeInsets.all(12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.info_outline,
                                  color: Colors.blue.shade700, size: 24),
                              SizedBox(width: 10.w),
                              Expanded(
                                child: Text(
                                  "يرجى تعبئة البيانات التالية المتعلقة بتعبئة الوقود بدقة، حيث سيتم إرسالها تلقائيًا للمسؤول بعد الحفظ.",
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.blue.shade900,
                                    fontFamily: "Almarai",
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 10.h),
                      CustomFuelForm(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          SendButton(
                            onPressed: () {
                              // Navigator.of(context).pushReplacementNamed(
                              //     PlantMaintenanceScreen.routeName);
                              cubit.sendFuelData();
                            },
                          ),
                          OutlinedButton.icon(
                            onPressed: () {
                              Navigator.of(context).pushReplacementNamed(
                                  PlantMaintenanceScreen.routeName);
                            },
                            icon: Icon(Icons.arrow_forward,
                                color: Colors.redAccent),
                            label: Text(
                              "تخطي",
                              style: TextStyle(
                                  fontSize: 16.sp,
                                  color: Colors.redAccent,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "Almarai"),
                            ),
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                  color: Colors.redAccent, width: 1.5),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 24.w, vertical: 12.h),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 30.h),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }



}
