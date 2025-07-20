import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_cubit.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_states.dart';
import 'package:fms/logic/on_road/on_road_cubit.dart';
import 'package:fms/logic/on_road/on_road_state.dart';
import 'package:fms/presentation/listeners/conver_trip_listener.dart';
import 'package:fms/presentation/screens/on_Road/widgets/trip_info.dart';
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
              }
              else{
                OnRoadCubit.get(context).changeBodyIndex(0);
              }
            }
            if (state is GetFuelDataFail) {
              Navigator.pop(context);
              if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
                showMessageDialog(
                    context: context,
                    isSucceeded: false,
                    message: state.message,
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
              }
              else
                {
                  showMessageDialog(
                    context: context,
                    isSucceeded: true,
                    message: "تم التسجيل بنجاح",
                    onPressedOk: () => OnRoadCubit.get(context).changeBodyIndex(2),
                  );
                }
            }
            if (state is SendFuelDataFail) {
              Navigator.pop(context);
              if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
                showMessageDialog(
                    context: context,
                    isSucceeded: false,
                    message: state.message,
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
                          height: 380.h,
                          child: Scrollbar(
                            thickness: 6,
                            radius: Radius.circular(10.r),
                            thumbVisibility: true,
                            controller: _scrollController,
                            child: SingleChildScrollView(
                              child: Padding(
                                padding: EdgeInsets.fromLTRB(8, 0, 0, 0),
                                child: Column(
                                  children: [
                                    GasStations(),
                                    SizedBox(height: 8.h),
                                    StyleCard(
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: TextField(
                                              controller: OnRoadCubit.get(
                                                      context)
                                                  .numberOfKilometersController,
                                              keyboardType:
                                                  TextInputType.number,
                                              decoration: _buildInputDecoration(
                                                  "عدد الكيلو مترات",
                                                  Icons.straighten),
                                              maxLines: 1,
                                            ),
                                          ),
                                          SizedBox(width: 12.h),
                                          ElevatedButton.icon(
                                            onPressed: () async =>
                                                await OnRoadCubit.get(context)
                                                    .pickImages(0),
                                            icon: Icon(Icons.upload_file,
                                                color: AppColors.mainColor),
                                            label: Text("رفع صورة العداد",
                                                style: TextStyle(
                                                  color: AppColors.mainColor,
                                                  fontFamily: "Almarai",
                                                )),
                                            style: _uploadButtonStyle(),
                                          ),
                                        ],
                                      ),
                                    ),
                                    StyleCard(
                                      child: Column(
                                        children: [
                                          TextField(
                                            controller: OnRoadCubit.get(context)
                                                .doubleFuelQuantityInnLitersController,
                                            keyboardType: TextInputType.number,
                                            decoration: _buildInputDecoration(
                                                "كمية الوقود باللتر",
                                                Icons.local_gas_station),
                                            maxLines: 1,
                                          ),
                                          SizedBox(height: 12.h),
                                          TextField(
                                            controller: OnRoadCubit.get(context)
                                                .fuelCostController,
                                            keyboardType: TextInputType.number,
                                            decoration: _buildInputDecoration(
                                                "تكلفة الوقود", Icons.money),
                                            maxLines: 1,
                                          ),
                                        ],
                                      ),
                                    ),
                                    // SizedBox(height: 8.h),
                                    StyleCard(
                                      child: CashPaymentMethod(),
                                    ),
                                    SizedBox(height: 8.h),
                                    StyleCard(
                                      child: Column(
                                        children: [
                                          TextField(
                                            controller: OnRoadCubit.get(context)
                                                .driverCommentController,
                                            keyboardType:
                                                TextInputType.multiline,
                                            maxLines: 3,
                                            decoration: _buildInputDecoration(
                                                "ملاحظات السائق",
                                                Icons.note_alt),
                                          ),
                                          SizedBox(height: 12.h),
                                          ElevatedButton.icon(
                                            onPressed: () async {
                                              await OnRoadCubit.get(context)
                                                  .pickImages(1);
                                            },
                                            icon: Icon(Icons.upload_file,
                                                color: AppColors.mainColor),
                                            label: Text("رفع صورة الفاتورة",
                                                style: TextStyle(
                                                  color: AppColors.mainColor,
                                                  fontFamily: "Almarai",
                                                )),
                                            style: _uploadButtonStyle(),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 8.h),
                                    if (OnRoadCubit.get(context)
                                        .images
                                        .isNotEmpty)
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "الصور المرفوعة:",
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: "Almarai",
                                              color: AppColors.mainColor,
                                            ),
                                          ),
                                          SizedBox(height: 10.h),
                                          GridView.count(
                                            crossAxisCount: 3,
                                            shrinkWrap: true,
                                            physics:
                                                NeverScrollableScrollPhysics(),
                                            crossAxisSpacing: 8,
                                            mainAxisSpacing: 8,
                                            children: OnRoadCubit.get(context)
                                                .images
                                                .map((image) => ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                      child: Image.file(
                                                          File(image.path),
                                                          fit: BoxFit.cover),
                                                    ))
                                                .toList(),
                                          ),
                                        ],
                                      ),
                                    SizedBox(height: 20.h),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            SendButton(
                              onPressed: () {
                                cubit.sendFuelData();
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

  InputDecoration _buildInputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w400,
          color: AppColors.mainColor,
          fontFamily: "Almarai"),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: Colors.grey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: AppColors.mainColor, width: 1.5.w),
      ),
      prefixIcon: Icon(icon),
    );
  }

  ButtonStyle _uploadButtonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: Colors.grey.shade100,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: AppColors.mainColor),
      ),
    );
  }
}
