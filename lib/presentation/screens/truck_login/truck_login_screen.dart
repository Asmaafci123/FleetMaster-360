import 'package:dropdown_search/dropdown_search.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/data/models/truck_model/truck_model.dart';
import 'package:fms/logic/truck_installations/truck_cubit.dart';
import 'package:fms/logic/truck_installations/truck_states.dart';
import 'package:fms/presentation/widgets/main_button.dart';
import 'package:animate_do/animate_do.dart'; // مكتبة للأنيميشن
import '../../../core/constants/app_strings.dart';
import '../../../core/thems/app_colors.dart';
import '../../../injection_container.dart';
import '../../../main.dart';
import '../../../utilis/dialogs/loading_dialog.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_drawer.dart';
import '../../widgets/custom_text_field.dart';
import '../user_login/user_login_screen.dart';

class TruckSelectionScreen extends StatefulWidget {
  static const routeName = 'TruckSelectionScreen';

  const TruckSelectionScreen({super.key});
  @override
  _TruckSelectionScreenState createState() => _TruckSelectionScreenState();
}

class _TruckSelectionScreenState extends State<TruckSelectionScreen> {
  String? selectedTruck;
  TextEditingController truckController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<TruckCubit>()..getTruckCollection(),
      child: BlocConsumer<TruckCubit, TruckStates>(
        listener: (context, state) {
          if (state is GetTruckCollectionFail) {
            if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
              showMessageDialog(
                  context: context,
                  isSucceeded: false,
                  message: state.message,
                  onPressedOk: () {
                    // logOut(context);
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

          if (state is InstallTruckLoading) {
            loadingAlertDialog(context);
          }
          if (state is InstallTruckSuccess) {
           // initializeService();
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => UserLoginScreen(isAdmin: false,),
                ));
          }
          if (state is InstallTruckFail) {
            if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
              showMessageDialog(
                  context: context,
                  isSucceeded: false,
                  message: state.message,
                  onPressedOk: () {
                    // logOut(context);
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
          var _cubit = TruckCubit.get(context);

          return Scaffold(
            backgroundColor: Colors.white,
            drawer: CustomDrawer(
              isAdmin: true,
            ),
            appBar: CustomAppBar(
                title: "تسجيل الشاحنة",
                onMenuPressed: () {},
                logout: true,
                onNotificationPressed: null),
            body: state is GetTruckCollectionLoading
                ? Scaffold(
                    backgroundColor: Color(0xFFF9F9F9),
                    body: Center(
                      child: CircularProgressIndicator(
                        color: AppColors.mainColor,
                      ),
                    ),
                  )
                : SingleChildScrollView(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('سجل بيانات الشاحنة:',
                            style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w700,
                                color: AppColors.mainColor,
                                fontFamily: "Almarai")),
                        SizedBox(height: 10.h),
                        Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              MyTextFormField(
                                controller: _cubit.phoneNumberController,
                                label: "رقم الموبيل",
                                errorText: _cubit.errorMessage ==
                                        "phone number isn't exit".tr()
                                    ? _cubit.errorMessage
                                    : null,
                                prefixIcon: Icons.phone_enabled_outlined,
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(RegExp("[0-9]")),
                                ],
                                validator: (String? value) {
                                  if (value!.isEmpty) return AppStrings.required.tr();
                                  if (!RegExp(r'^(010|011|012|015)[0-9]{8}$').hasMatch(value)) {
                                    return "رقم الموبايل غير صحيح";
                                  }
                                  return null;
                                },
                                keyboardType: TextInputType.number,
                              ),
                              SizedBox(height: 16.h),
                              DropdownSearch<TruckModel>(
                                popupProps: PopupProps.dialog(
                                  showSearchBox: true,
                                  fit: FlexFit.loose,
                                  searchFieldProps: TextFieldProps(
                                    decoration: InputDecoration(
                                      contentPadding: EdgeInsets.symmetric(
                                          vertical: 10.h, horizontal: 12.w),
                                      border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(10.r)),
                                      labelText: "الشاحنة",
                                      labelStyle: TextStyle(
                                          fontSize: 20.sp,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.mainColor,
                                          fontFamily: "Almarai"),
                                      hintText: "الشاحنة",
                                      hintStyle: TextStyle(
                                          fontSize: 20.sp,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.mainColor,
                                          fontFamily: "Almarai"),
                                    ),
                                  ),
                                ),
                                items: TruckCubit.get(context).truckCollection,
                                dropdownDecoratorProps: DropDownDecoratorProps(
                                  dropdownSearchDecoration: InputDecoration(
                                    hintText: "اختر رقم الشاحنة",
                                    labelText: "الشاحنة",
                                    labelStyle: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14.sp,
                                        color: Colors.grey[600],
                                        fontFamily: "Almarai"),
                                    contentPadding: EdgeInsets.symmetric(
                                        vertical: 12.h, horizontal: 16.w),
                                    border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8.r)),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.r),
                                      borderSide: BorderSide(
                                          width: 1.5, color: AppColors.mainColor),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.r),
                                      borderSide: BorderSide(
                                          color: Colors.grey[400]!, width: 1.0),
                                    ),
                                  ),
                                ),
                                itemAsString: (item) => item.truckNumber ?? "",
                                onChanged: (TruckModel? newValue) {
                                  // setState(() {
                                  //   selectedTruck = newValue;
                                  //   truckController.text = newValue ?? '';
                                  // });
                                  //TruckCubit.get(context).currentTruck=newValue;
                                  TruckCubit.get(context)
                                      .changeSelectedTruck(newValue);
                                },
                                selectedItem: TruckCubit.get(context).currentTruck,
                              ),
                              SizedBox(height: 16.h),
                            ],
                          ),
                        ),
                        AnimatedSwitcher(
                          duration: Duration(milliseconds: 500),
                          transitionBuilder: (child, animation) =>
                              FadeTransition(opacity: animation, child: child),
                          child: _cubit.currentTruck != null
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 20.h),
                                    Text('تفاصيل الشاحنة المختارة:',
                                        style: TextStyle(
                                            fontSize: 20.sp,
                                            fontWeight: FontWeight.w800,
                                            fontFamily: "Almarai",
                                            color: AppColors.mainColor)),
                                    SizedBox(height: 10.h),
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
                                            _truckDetailRow(
                                                Icons.local_shipping,
                                                'رقم الشاحنة',
                                                TruckCubit.get(context)
                                                        .currentTruck
                                                        ?.truckNumber ??
                                                    ""),
                                            _truckDetailRow(
                                                Icons.check_circle,
                                                'الحالة',
                                                TruckCubit.get(context)
                                                        .currentTruck
                                                        ?.truckStatus ??
                                                    ""),
                                            _truckDetailRow(
                                                Icons.access_time,
                                                'آخر فحص',
                                                TruckCubit.get(context)
                                                        .currentTruck
                                                        ?.truckLastCheck ??
                                                    ""),
                                            _truckDetailRow(
                                                Icons.location_on,
                                                'الموقع',
                                                TruckCubit.get(context)
                                                        .currentTruck
                                                        ?.truckLastLocation ??
                                                    ""),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 80.h),
                                    MainButton(
                                      title: "تسجيل",
                                      onPressed: () {
                                        if(_formKey.currentState!.validate())
                                          {
                                            _cubit.installTruck();
                                          }

                                      },
                                    ),
                                  ],
                                )
                              : Center(child: _buildPlaceholder()),
                        )
                      ],
                    ),
                  ),
          );
        },
      ),
    );
  }

  Widget _truckDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        children: [
          Icon(icon, color: AppColors.mainColor, size: 22.sp),
          SizedBox(width: 10.w),
          Text("$label:",
              style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Almarai",
                  color: AppColors.mainColor)),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(value,
                style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    fontFamily: "Almarai",
                    color: Colors.black54)),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(Icons.local_shipping,
            size: 80.sp, color: Colors.grey[400]), // أيقونة تعبيرية
        SizedBox(height: 10.h),
        Text(
          "لم يتم اختيار شاحنة بعد",
          style: TextStyle(
            fontSize: 18.sp,
            color: Colors.grey[600],
            fontFamily: "Almarai",
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
