import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_cubit.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_states.dart';
import 'package:fms/logic/on_road/on_road_cubit.dart';
import 'package:fms/logic/on_road/on_road_state.dart';
import 'package:fms/presentation/listeners/conver_trip_listener.dart';
import 'package:fms/presentation/screens/fuel/widgets/custom_fuel_form.dart';
import 'package:fms/presentation/screens/on_Road/widgets/trip_info.dart';
import 'package:fms/presentation/widgets/expiration_token_dialog.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/thems/app_colors.dart';
import '../../../../utilis/dialogs/message_dialog.dart';
import '../../../helper.dart';
import '../../fuel/widgets/send_button.dart';
import '../../fuel/widgets/style_card.dart';
import '../../plant_maintenance_screen/plant_maintenance_screen.dart';
import 'cash_payment_method.dart';
import 'gas_stations.dart';

class Fuel extends StatefulWidget {
  const Fuel({
    super.key,
  });

  @override
  State<Fuel> createState() => _FuelState();
}

class _FuelState extends State<Fuel> {
  final ScrollController _scrollController = ScrollController();
  final _formKey = GlobalKey<FormState>();
  bool _calledOnce = false;

  bind() async {
    context.read<OnRoadCubit>().getFuelData();
  }

  @override
  void initState() {
    bind();
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ConfirmConvertTripCubit, ConfirmConvertTripStates>(
      listener: confirmConvertTripListener,
      builder: (context, state) {
        return BlocConsumer<OnRoadCubit, OnRoadStates>(
          listener: (context, state) {
            if (state is SelectImagesNumberOfKilometersSuccess) {}
            if (state is GetFuelDataLoading) {
              loadingAlertDialog(context);
            }
            if (state is GetFuelDataSuccess) {
              final isConverted = state.getFuelDataResponse?.data.isConverted;
              //   bool isConverted =true;
              if (isConverted == true && !_calledOnce) {
                _calledOnce = true;
                ConfirmConvertTripCubit.get(context).confirmConvertTrip();
              } else {
                OnRoadCubit.get(context).changeBodyIndex(0);
              }
            }
            if (state is GetFuelDataFail) {
              Navigator.pop(context);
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
                  //onPressedOk: () => Navigator.pop(context),
                );
              }
            }

            if (state is SendFuelDataLoading) {
              loadingAlertDialog(context);
            }
            if (state is SendFuelDataSuccess) {
              Navigator.pop(context);
              final isConverted = state.sendFuelDataResponse?.data?.isConverted;
              //  bool isConverted =true;
              if (isConverted == true && !_calledOnce) {
                _calledOnce = true;
                ConfirmConvertTripCubit.get(context).confirmConvertTrip();
              } else {
                showMessageDialog(
                  context: context,
                  isSucceeded: true,
                  message: "تم التسجيل بنجاح",
                  onPressedOk: () =>
                      OnRoadCubit.get(context).changeBodyIndex(2),
                );
              }
            }
            if (state is SendFuelDataFail) {
              Navigator.pop(context);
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
                );
              }
            }
          },
          builder: (context, state) {
            var cubit = OnRoadCubit.get(context);
            return SingleChildScrollView(
              child: Column(
                children: [
                  TripInfo(
                    distance: AppConstants.lastDistance ?? 0,
                  ),
                  Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 10.h),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.5,
                          child: Scrollbar(
                            thickness: 6,
                            radius: Radius.circular(10.r),
                            thumbVisibility: true,
                            controller: _scrollController,
                            child: SingleChildScrollView(
                              controller: _scrollController,
                              child: Padding(
                                padding: EdgeInsets.fromLTRB(8, 0, 0, 0),
                                child:
                                    Form(key: _formKey, child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "يرجى تعبئة البيانات التالية المتعلقة بتعبئة الوقود بدقة.",
                                          style:TextStyles.font18Medium(
                                            context,
                                          ).copyWith(color: AppColors.primaryDark)
                                        ),
                                        SizedBox(height: 20.h,),
                                        const CustomFuelForm(),
                                      ],
                                    )),
                              ),
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            SendButton(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  if (OnRoadCubit.get(context).images.isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          backgroundColor: AppColors.redColor,
                                            content: Text("الرجاء رفع صورة العداد و صورة الفاتورة",style: TextStyles.font18Medium(
                                          context,
                                        ).copyWith(color: Colors.white),)));
                                    return;
                                  }
                                  cubit.sendFuelData();
                                }
                              },
                            ),
                            Spacer(),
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
                ],
              ),
            );
          },
        );
      },
    );
  }
}
