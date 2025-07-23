import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/data/data_sources/local_data_source.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_cubit.dart';
import 'package:fms/logic/confirm%20_convert/confirm_convert_trip_states.dart';
import 'package:fms/logic/on_road/on_road_state.dart';
import 'package:fms/presentation/listeners/conver_trip_listener.dart';
import 'package:fms/presentation/screens/fuel/widgets/send_button.dart';
import 'package:fms/presentation/screens/fuel/widgets/style_card.dart';
import 'package:fms/presentation/screens/plant_maintenance_screen/plant_maintenance_screen.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/thems/app_colors.dart';
import '../../../logic/on_road/on_road_cubit.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../helper.dart';
import '../../widgets/custom_app_bar.dart';
import '../notification/notification_screen.dart';
import '../on_Road/widgets/cash_payment_method.dart';
import '../on_Road/widgets/gas_stations.dart';

class FuelScreen extends StatefulWidget {
  static const routeName = 'FuelScreen';
  const FuelScreen({super.key});

  @override
  State<FuelScreen> createState() => _FuelScreenState();
}

class _FuelScreenState extends State<FuelScreen> {
  bool _calledOnce = false;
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
              Navigator.of(context).pop();
              final isConverted = state.getFuelDataResponse?.data.isConverted;
              if (isConverted == true && !_calledOnce) {
                _calledOnce = true;
                ConfirmConvertTripCubit.get(context).confirmConvertTrip();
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
                      logOutFuelMaintenance(context,false,shouldShowDialog: true);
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
              else {
                Navigator.of(context)
                    .pushReplacementNamed(PlantMaintenanceScreen.routeName);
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
                      logOutFuelMaintenance(context,false,shouldShowDialog: true);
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
                      GasStations(),
                      SizedBox(height: 16.h),
                      StyleCard(
                        child: Column(
                          children: [
                            TextField(
                              controller: cubit.numberOfKilometersController,
                              keyboardType: TextInputType.number,
                              decoration: _buildInputDecoration(
                                  "عدد الكيلو مترات", Icons.straighten),
                              maxLines: 1,
                            ),
                            SizedBox(height: 12.h),
                            ElevatedButton.icon(
                              onPressed: () async => await cubit.pickImages(0),
                              icon: Icon(Icons.upload_file,
                                  color: AppColors.mainColor),
                              label: Text("رفع صورة العداد",
                                  style: TextStyle(color: AppColors.mainColor)),
                              style: _uploadButtonStyle(),
                            ),
                          ],
                        ),
                      ),
                      StyleCard(
                        child: Column(
                          children: [
                            TextField(
                              controller:
                                  cubit.doubleFuelQuantityInnLitersController,
                              keyboardType: TextInputType.number,
                              decoration: _buildInputDecoration(
                                  "كمية الوقود باللتر",
                                  Icons.local_gas_station),
                              maxLines: 1,
                            ),
                            SizedBox(height: 12.h),
                            TextField(
                              controller: cubit.fuelCostController,
                              keyboardType: TextInputType.number,
                              decoration: _buildInputDecoration(
                                  "تكلفة الوقود", Icons.money),
                              maxLines: 1,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 16.h),
                      StyleCard(
                        child: CashPaymentMethod(),
                      ),
                      SizedBox(height: 16.h),
                      StyleCard(
                        child: Column(
                          children: [
                            TextField(
                              controller: cubit.driverCommentController,
                              keyboardType: TextInputType.multiline,
                              maxLines: 3,
                              decoration: _buildInputDecoration(
                                  "ملاحظات السائق", Icons.note_alt),
                            ),
                            SizedBox(height: 12.h),
                            ElevatedButton.icon(
                              onPressed: () async => await cubit.pickImages(1),
                              icon: Icon(Icons.upload_file,
                                  color: AppColors.mainColor),
                              label: Text("رفع صورة الفاتورة",
                                  style: TextStyle(color: AppColors.mainColor)),
                              style: _uploadButtonStyle(),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 16.h),
                      if (cubit.images.isNotEmpty)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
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
                              physics: NeverScrollableScrollPhysics(),
                              crossAxisSpacing: 8,
                              mainAxisSpacing: 8,
                              children: cubit.images
                                  .map((image) => ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Image.file(File(image.path),
                                            fit: BoxFit.cover),
                                      ))
                                  .toList(),
                            ),
                          ],
                        ),
                      SizedBox(height: 20.h),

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
