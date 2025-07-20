import 'dart:async';
import 'dart:convert';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_cubit.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_states.dart';
import 'package:fms/logic/loading/loading_cubit.dart';
import 'package:fms/presentation/listeners/conver_trip_listener.dart';
import 'package:fms/presentation/screens/weight/widgets/comment_dialog.dart';
import 'package:fms/presentation/screens/weight/widgets/end_empty_weight_hint.dart';
import 'package:fms/presentation/screens/weight/widgets/headline.dart';
import 'package:fms/presentation/screens/weight/widgets/weight_card.dart';
import 'package:fms/presentation/widgets/main_button.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/thems/app_colors.dart';
import '../../../logic/loading/loading_states.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../helper.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_drawer.dart';
import '../../widgets/custom_text_field.dart';
import '../notification/notification_screen.dart';

class WeightDetailsPage extends StatefulWidget {
  static const routeName = 'WeightDetailsPage';

  const WeightDetailsPage({super.key});

  @override
  State<WeightDetailsPage> createState() => _WeightDetailsPageState();
}

class _WeightDetailsPageState extends State<WeightDetailsPage> {
  late WebSocketChannel channel;

  late LoadingCubit loadingCubit;
  Timer? _pingTimer;
  bool _calledOnce = false;
  @override
  void initState() {
    super.initState();
    loadingCubit = context.read<LoadingCubit>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadingCubit.getWeightInfo();
    });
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
        print('Received message: $message');
        try {
          final data = jsonDecode(message);
          switch (data['status']) {
            case 'empty_weight_started':
              final startTime = DateTime.parse(data['time']);
              loadingCubit.setEmptyStartTime(startTime);
              break;
            case 'empty_weight_ended':
              final endTime = DateTime.parse(data['time']);
              final emptyTruckWight = double.parse(data["Weight_value"]);
              loadingCubit.setEmptyEndTime(endTime, emptyTruckWight);
              break;
            case 'gross_weight_started':
              final startTime = DateTime.parse(data['time']);
              loadingCubit.setGrossStartTime(startTime);
              break;
            case 'gross_weight_ended':
              final endTime = DateTime.parse(data['time']);
              final grossTruckWight = double.parse(data["Weight_value"]);
              loadingCubit.setGrossEndTime(endTime, grossTruckWight);
              break;
          }
        } catch (e) {
          print("Error parsing WebSocket message: $e");
        }
      },
      onDone: () {
        print('❌ WebSocket connection closed.');
        Future.delayed(Duration(seconds: 5), () {
          setupWebSocket();
        });
      },
      onError: (error) {
        print('❌ WebSocket error: $error');
      },
    );
  }

  String formatTime(String timeFromServer) {
    final DateTime parsedTime = DateTime.parse(timeFromServer);
    final String formattedTime =
        DateFormat('yyyy-MM-dd – HH:mm').format(parsedTime);
    return formattedTime;
  }

  @override
  void dispose() {
    channel.sink.close();
    _pingTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ConfirmConvertTripCubit, ConfirmConvertTripStates>(
      listener: confirmConvertTripListener,
      builder: (context, state) {
        return BlocConsumer<LoadingCubit, LoadingStates>(
          listener: (context, state) {
            if (state is SetEmptyStartTimeSuccess) {}
            if (state is SetEmptyEndTimeSuccess) {}
            if (state is SetGrossStartTimeSuccess) {}
            if (state is SetGrossEndTimeSuccess) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return StatefulBuilder(
                      builder: (context, setState) {
                        return AlertDialog(
                          title: Text(
                            "ملاحظاتك لسائق السفر",
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Almarai",
                              color: AppColors.mainColor,
                            ),
                          ),
                          content: SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                MyTextFormField(
                                  controller: LoadingCubit.get(context)
                                      .loadingDriverComment,
                                  label: "اكتب ملاحظاتك هنا",
                                  prefixIcon: Icons.person_outline_sharp,
                                  validator: (String? value) {
                                    if (value!.isEmpty) {
                                      return AppStrings.required.tr();
                                    }
                                    return null;
                                  },
                                  keyboardType: TextInputType.text,
                                  maxLines: 3,
                                ),
                              ],
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                                LoadingCubit.get(context)
                                    .senLoadingDriverCommentToRoad();
                              },
                              child: Text(
                                "موافق",
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "Almarai",
                                  color: AppColors.mainColor,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                );
              });
            }
            if (state is SendLoadingDriverCommentFail) {
              Navigator.pop(context);
              showMessageDialog(
                  context: context, message: state.message, isSucceeded: false);
            }
            if (state is SendLoadingDriverCommentSuccess) {

              Navigator.pop(context);
              //final isConverted =state.sendLoadingDriverCommentResponse?.data?.isConverted;
               bool isConverted =true;
              if (isConverted == true && !_calledOnce) {
                _calledOnce = true;
                ConfirmConvertTripCubit.get(context).confirmConvertTrip();
              }
              else
                {
                  final routeName = state.sendLoadingDriverCommentResponse?.data?.screen;
                  if (routeName != null && validRoutes.contains(routeName)) {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      routeName,
                          (Route<dynamic> route) => false,
                    );
                  } else {
                    showMessageDialog(
                      context: context,
                      isSucceeded: false,
                      message: 'وجهة غير صالحة: $routeName',
                    );
                  }
                }
            }
            if (state is GetWeightInfoLoading) {
              loadingAlertDialog(context);
            }
            if (state is GetWeightInfoFail) {
              showMessageDialog(
                  context: context, message: state.message, isSucceeded: false);
            }
            if (state is GetWeightInfoSuccess) {
              Navigator.of(context).pop();
            }
          },
          builder: (context, state) {
            return Scaffold(
              backgroundColor: Colors.white,
              drawer: const CustomDrawer(
                isAdmin: false,
              ),
              appBar: CustomAppBar(
                  title: "تفاصيل الوزن",
                  onMenuPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                  onNotificationPressed: () {
                    Navigator.of(context)
                        .pushNamed(NotificationScreen.routeName);
                  }),
              body: state is SendLoadingDriverCommentLoading
                  ? Scaffold(
                      backgroundColor: AppColors.whiteColor,
                      body: Center(
                        child: CircularProgressIndicator(
                          color: AppColors.mainColor,
                        ),
                      ),
                    )
                  : SingleChildScrollView(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            vertical: 20.h, horizontal: 16.w),
                        child: Column(
                          children: [
                            const HeadlineForWeight(),
                            SizedBox(height: 16.h),
                            state is SetEmptyEndTimeSuccess
                                ? EndEmptyWeightHint()
                                : SizedBox(),
                            SizedBox(height: 16.h),
                            WeightCard(
                              mainIcon: Icons.scale_outlined,
                              title: "الوزن الفارغ",
                              weightValue:
                                  LoadingCubit.get(context).emptyStartTime ==
                                          null
                                      ? "لم يبدأ بعد"
                                      : LoadingCubit.get(context)
                                                  .emptyTruckWeight ==
                                              null
                                          ? "جارى الوزن"
                                          : LoadingCubit.get(context)
                                                  .emptyTruckWeight
                                                  .toString() ??
                                              "0",
                              startIcon: Icons.access_time_outlined,
                              startTime:
                                  LoadingCubit.get(context).emptyStartTime ==
                                          null
                                      ? "--:--"
                                      : formatTime(LoadingCubit.get(context)
                                          .emptyStartTime
                                          .toString()),
                              endIcon: Icons.access_time_filled,
                              endTime:
                                  LoadingCubit.get(context).emptyEndTime == null
                                      ? "--:--"
                                      : formatTime(LoadingCubit.get(context)
                                          .emptyEndTime
                                          .toString()),
                              isDisabled:
                                  LoadingCubit.get(context).emptyStartTime ==
                                          null
                                      ? true
                                      : false,
                              isCompleted:
                                  LoadingCubit.get(context).emptyEndTime != null
                                      ? true
                                      : false, // غير نشط بعد
                            ),
                            SizedBox(height: 12.h),
                            WeightCard(
                              mainIcon: Icons.scale,
                              title: "الوزن القائم",
                              weightValue: LoadingCubit.get(context)
                                          .grossStartTime ==
                                      null
                                  ? "لم يبدأ بعد"
                                  : LoadingCubit.get(context).grossEndTime ==
                                          null
                                      ? "جارى الوزن"
                                      : LoadingCubit.get(context)
                                              .grossTruckWeight
                                              .toString() ??
                                          "0",
                              startIcon: Icons.access_time_outlined,
                              startTime:
                                  LoadingCubit.get(context).grossStartTime ==
                                          null
                                      ? "--:--"
                                      : formatTime(LoadingCubit.get(context)
                                          .grossStartTime
                                          .toString()),
                              endIcon: Icons.access_time_filled,
                              endTime:
                                  LoadingCubit.get(context).grossEndTime == null
                                      ? "--:--"
                                      : formatTime(LoadingCubit.get(context)
                                          .grossEndTime
                                          .toString()),
                              isDisabled:
                                  LoadingCubit.get(context).grossStartTime ==
                                          null
                                      ? true
                                      : false,
                              isCompleted:
                                  LoadingCubit.get(context).grossEndTime != null
                                      ? true
                                      : false,
                            ),
                            SizedBox(height: 80.h),
                            MainButton(
                              title: "التالي",
                              onPressed: () {
                                WidgetsBinding.instance.addPostFrameCallback(
                                  (_) {
                                    showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return CommentDialog(
                                              commentController:
                                                  LoadingCubit.get(context)
                                                      .loadingDriverComment,
                                              senLoadingDriverCommentToRoad:
                                                  () async {
                                                LoadingCubit.get(context)
                                                    .senLoadingDriverCommentToRoad();
                                              });
                                        });
                                  },
                                );
                              },
                            ),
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
