import 'dart:async';
import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/logic/truck_faults/truck_faults_cubit.dart';
import 'package:fms/presentation/screens/maintenance/widgets/time_widget.dart';
import 'package:fms/presentation/screens/maintenance/widgets/truck_issues.dart';
import 'package:fms/presentation/screens/precheck/precheck_screen.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/thems/app_colors.dart';
import '../../../data/data_sources/secure_storage.dart';
import '../../../data/models/truck_model/truck_model.dart';
import '../../../logic/truck_faults/truck_faults_states.dart';
import '../../../utilis/dialogs/loading_dialog.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../helper.dart';
import '../../widgets/custom_app_bar.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../../widgets/custom_drawer.dart';
import '../home/home_screen.dart';
import '../notification/notification_screen.dart';

class CarInspectionScreen extends StatefulWidget {
  static const routeName = 'CarInspectionScreen';

  const CarInspectionScreen({super.key});
  @override
  _CarInspectionScreenState createState() => _CarInspectionScreenState();
}

class _CarInspectionScreenState extends State<CarInspectionScreen> {
  late WebSocketChannel channel;
  bool inMaintenance = true;
  late Timer _timer;
  int _seconds = 0;
  bool isReplaced = false;
  String? newTruckId;
  TruckModel? replacedTruck;
  Timer? _pingTimer;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      TruckFaultsCubit.get(context).getTruckFaults();
    });
    if (AppConstants.maintenanceStartDateTime != null) {
      loadStartTime();
    }
    else
      {
        startTimer();
      }
    setupWebSocket();
  }

  void setupWebSocket() {

    final url = Uri.parse(
      'wss://more4u.cemex.com.eg/fmstesting/ws?truckId=${AppConstants.installedTruck!.truckId!}&userNumber=${AppConstants.userNumber}',
    );

    channel = WebSocketChannel.connect(url);
    _pingTimer = Timer.periodic(Duration(seconds: 10), (_) {
      try {
        channel.sink.add(jsonEncode({'type': 'ping'}));
        print('📡 Ping sent');
      } catch (e) {
        print('❌ Error sending ping: $e');
      }
    });
    channel.stream.listen(
          (message) {
        print('✅ WebSocket Connected. First message received: $message');
        try {
          final data = jsonDecode(message);
          final SecureStorage secureStorage=SecureStorageImpl();
          secureStorage.deleteSecureData('maintenance start time');
          AppConstants.maintenanceStartDateTime = null;
          if (data['status'] == 'maintenance_done') {
            stopTimer();
            setState(() {
              inMaintenance = false;
            });
            Navigator.of(context).pushReplacementNamed(PreCheckScreen.routeName);
          } else if (data['status'] == 'replaced') {
            stopTimer();
            setState(() {
              inMaintenance = false;
              isReplaced = true;
              replacedTruck = TruckModel.fromJson(data['truck']);
            });
            Navigator.of(context).pushReplacementNamed(TripsScreen.routeName);
          }
        } catch (e) {

          if (message.contains('maintenance_done')) {
            stopTimer();
            setState(() {
              inMaintenance = false;
            });
            Navigator.of(context).pushReplacementNamed(PreCheckScreen.routeName);
          }
        }
      },
      onDone: () {
        print('❌ WebSocket connection closed.');
      },
      onError: (error) {
        print('❌ WebSocket error: $error');
      },
    );
  }

  void startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (inMaintenance) {
        setState(() {
          _seconds++;
        });
      } else {
        timer.cancel();
      }
    });
  }

  void loadStartTime() async {
    if (AppConstants.maintenanceStartDateTime != null) {
      final now = DateTime.now();
      final difference =
          now.difference(AppConstants.maintenanceStartDateTime!).inSeconds;
      setState(() {
        _seconds = difference;
      });
    }
    startTimer();
  }

  void stopTimer() {
    _timer.cancel();
  }

  @override
  void dispose() {
    stopTimer();
    channel.sink.close();
    super.dispose();
  }

  final elapsedTime = 1000;
  Color getTimerColor() {
    if (elapsedTime < 300) return Colors.green; // أقل من 5 دقائق
    if (elapsedTime < 900) return Colors.orange; // أقل من 15 دقيقة
    return Colors.red; // أكثر من 15 دقيقة
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TruckFaultsCubit, MalFunctionsStates>(
      listener: (context, state) {

        if (state is GetTruckMaintenanceResultLoading) {
          loadingAlertDialog(context);
        }
        if (state is GetTruckMaintenanceResultSuccess) {
          showMessageDialog(
              context: context,
              message: state.message,
              isSucceeded: true,
              onPressedOk: () {
                if (state.message ==
                    AppStrings.theMaintenanceHasBeenCompleted.tr()) {
                  Navigator.of(context).pushNamed(PreCheckScreen.routeName);
                } else if (state.message ==
                    AppStrings.theTruckHasBeenReplaced.tr()) {
                  Navigator.of(context).pushNamed(TripsScreen.routeName);
                } else {
                  Navigator.pop(context);
                }
              });
        }
        if (state is GetTruckMaintenanceResultFail) {
          Navigator.pop(context);
          if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
            showMessageDialog(
                context: context,
                isSucceeded: false,
                message: state.message,
                onPressedOk: () {
                  logOut(context,false);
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
        var _cubit = TruckFaultsCubit.get(context);
        return Scaffold(
          backgroundColor: Colors.white,
          drawer:  const CustomDrawer(isAdmin: false,),
          appBar: CustomAppBar(
              title: "حالة الشاحنة",
              onMenuPressed: () {
                Scaffold.of(context).openDrawer();
              },
              onNotificationPressed: () {
                Navigator.of(context).pushNamed(NotificationScreen.routeName);
              }),
          body: Padding(
            padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),
            child: state is GetMalFunctionsLoading
                ? Scaffold(
                    backgroundColor: AppColors.whiteColor,
                    body: Center(
                      child: CircularProgressIndicator(
                        color: AppColors.mainColor,
                      ),
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 20.h),
                      TimeWidget(
                        seconds: _seconds,
                      ),
                      // SizedBox(height: 20.h),
                      // CircularProgressIndicator(
                      //   valueColor: AlwaysStoppedAnimation(getTimerColor()),
                      //   strokeWidth: 8,
                      // ),

                      SizedBox(height: 40.h),
                      Row(
                        children: [
                          Text(
                            "اعطال الشاحنة",
                            style: TextStyle(
                              fontSize: 22.sp,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Almarai",
                              color: AppColors.mainColor,
                            ),
                          ),
                          Spacer()
                        ],
                      ),
                      SizedBox(height: 10.h),
                      Expanded(
                        child: TruckIssues(
                          truckFaults: _cubit.truckFaults,
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors
                              .pinkAccent, //change background color of button
                          backgroundColor:
                              AppColors.mainColor, //change text color of button
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15.r),
                          ),
                          elevation: 10.0,
                        ),
                        onPressed: () {
                         _cubit.getTruckMaintenanceResult();
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 20.w, vertical: 10.h),
                          child: Text("تحديث البيانات",
                              style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                  fontFamily: "Almarai")),
                        ),
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }
}
