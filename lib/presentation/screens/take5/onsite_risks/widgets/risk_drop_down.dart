import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/data/models/onsite_risk_model/onsite_risk_model.dart';

import '../../../../../core/thems/app_colors.dart';
class RisksDropDown extends StatelessWidget {

  final String?hint;
  final OnSiteRiskModel?value;
  final List<OnSiteRiskModel>? items;
  final void Function(OnSiteRiskModel?)? onChanged;
  const RisksDropDown({super.key,required this.hint,required this.value,required this.items,required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 4.0.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: AppColors.mainColor, width: 1.0),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<OnSiteRiskModel>(
          isExpanded: true,
          hint: Text(
            hint??"",
              style: TextStyles.font14Medium(
                context,
              ).copyWith(color: AppColors.darkGrey)
          ),
          value: value,
          dropdownColor: Colors.white,
          items: items?.map((OnSiteRiskModel item) {
            return DropdownMenuItem<OnSiteRiskModel>(
              value: item,
              child: Text(
                item.name??"",
                  style: TextStyles.font18Medium(
                    context,
                  ).copyWith(color: AppColors.primaryDark)
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
