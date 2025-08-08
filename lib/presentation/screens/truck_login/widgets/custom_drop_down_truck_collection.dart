import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/data/models/truck_model/truck_model.dart';
import 'package:fms/logic/truck_installations/truck_cubit.dart';
class CustomDropDownTruckCollection extends StatelessWidget {
  const CustomDropDownTruckCollection({super.key});

  @override
  Widget build(BuildContext context) {
    return DropdownSearch<TruckModel>(
      popupProps: PopupProps.dialog(
        showSearchBox: true,
        fit: FlexFit.loose,
        searchFieldProps: TextFieldProps(
          decoration: InputDecoration(
            contentPadding:
            EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r)),
            labelText: "الشاحنة",
            labelStyle: TextStyles.font18Medium(context).copyWith(
              color: AppColors.darkGray,
            ),
            hintText: "الشاحنة",
            hintStyle: TextStyles.font18Medium(context).copyWith(
              color: AppColors.darkGray,
            ),
          ),
        ),
      ),
      items: TruckCubit.get(context).truckCollection,
      dropdownDecoratorProps: DropDownDecoratorProps(
        dropdownSearchDecoration: InputDecoration(
          hintText: "اختر رقم الشاحنة",
          labelText: "الشاحنة",
          labelStyle: TextStyles.font18Medium(context).copyWith(
            color: AppColors.darkGray,
          ),
          isDense: false,
          contentPadding: EdgeInsets.symmetric(vertical:16.h, horizontal: 16.w),
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide:
            BorderSide(width: 1.5.w, color: AppColors.primaryDark),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide:
            BorderSide(color: Colors.grey[400]!, width: 1.0),
          ),
        ),
      ),
      itemAsString: (item) => item.truckNumber ?? "",
      onChanged: (TruckModel? newValue) {
        TruckCubit.get(context).changeSelectedTruck(newValue);
      },
      selectedItem: TruckCubit.get(context).currentTruck,
    );
  }
}
