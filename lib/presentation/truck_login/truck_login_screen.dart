import 'package:dropdown_search/dropdown_search.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/data/models/truck_model/truck_model.dart';
import 'package:fms/logic/truck_installations/truck_cubit.dart';
import 'package:fms/logic/truck_installations/truck_states.dart';
import 'package:fms/presentation/widgets/main_button.dart';
import 'package:animate_do/animate_do.dart'; // مكتبة للأنيميشن

import '../../core/thems/app_colors.dart';

class TruckSelectionScreen extends StatefulWidget {
  static const routeName = 'TruckSelectionScreen';

  const TruckSelectionScreen({super.key});
  @override
  _TruckSelectionScreenState createState() => _TruckSelectionScreenState();
}

class _TruckSelectionScreenState extends State<TruckSelectionScreen> {
  String? selectedTruck;
  TextEditingController truckController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TruckCubit, TruckStates>(
      listener: (context, state) {

      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Color(0xFFF9F9F9), // خلفية خفيفة
          appBar: AppBar(
            backgroundColor: Colors.white,
            centerTitle: true,
            elevation: 2,
            title: Text("تحديد الشاحنة",
                style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.mainColor,
                    fontFamily: "Almarai")),
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('أدخل رقم الشاحنة:',
                    style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.mainColor,
                        fontFamily: "Almarai")),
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
                  items: TruckCubit.get(context).trucks,
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      hintText: "اختر رقم الشاحنة",
                      labelText: "الشاحنة",
                      labelStyle: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.mainColor,
                          fontFamily: "Almarai"),
                      contentPadding: EdgeInsets.symmetric(
                          vertical: 12.h, horizontal: 16.w),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r)),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide:
                            BorderSide(width: 1.5, color: AppColors.mainColor),
                      ),
                    ),
                  ),
                  itemAsString: (item) => item.truckNumber,
                  onChanged: (TruckModel? newValue) {
                    // setState(() {
                    //   selectedTruck = newValue;
                    //   truckController.text = newValue ?? '';
                    // });
                    //TruckCubit.get(context).currentTruck=newValue;
                    TruckCubit.get(context).changeSelectedTruck(newValue);
                  },
                  selectedItem: TruckCubit.get(context).currentTruck,
                ),
                SizedBox(height: 16.h),
                state is ChangeCurrentTruckSuccess?
                  FadeInUp(
                    duration: Duration(milliseconds: 500),
                    child: Column(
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
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(16.0.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _truckDetailRow(Icons.local_shipping,
                                    'رقم الشاحنة', TruckCubit.get(context).currentTruck?.truckNumber??""),
                                _truckDetailRow(Icons.check_circle, 'الحالة',
                                    TruckCubit.get(context).currentTruck?.truckStatus??""),
                                _truckDetailRow(Icons.access_time, 'آخر فحص',
                                    TruckCubit.get(context).currentTruck?.truckLastCheck??""),
                                _truckDetailRow(Icons.location_on, 'الموقع',
                                    TruckCubit.get(context).currentTruck?.truckLastLocation??""),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 200.h),
                        MainButton(
                          title: "تسجيل",
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ): Center(child: _buildPlaceholder()),
              ],
            ),
          ),
        );
      },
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
        Icon(Icons.local_shipping, size: 80.sp, color: Colors.grey[400]), // أيقونة تعبيرية
        SizedBox(height: 10.h),
        Text(
          "لم يتم اختيار شاحنة بعد",
          style: TextStyle(fontSize: 18.sp, color: Colors.grey[600], fontFamily: "Almarai",),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
