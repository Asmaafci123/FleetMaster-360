import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/utils/app_styles.dart';

import '../../../../core/thems/app_colors.dart';
import '../../../../data/models/cash_payment_method_model/cash_payment_method_model.dart';
import '../../../../logic/on_road/on_road_cubit.dart';

class CashPaymentMethod extends StatelessWidget {
  const CashPaymentMethod ({super.key});


  IconData? getIconFromName(String? iconName) {
    switch (iconName) {
      case "payment":
        return Icons.payment;
      case "wallet":
        return Icons.account_balance_wallet;
      case "card":
        return Icons.credit_card;
      case "cash":
        return Icons.attach_money;
      default:
        return Icons.help_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<CashPaymentMethodModel>(
      value: OnRoadCubit.get(context).selectedCashPaymentMethodModel,
      decoration: InputDecoration(
        labelText: "طريقة الدفع",
        labelStyle: TextStyles.font18Medium(
          context,
        ).copyWith(color: AppColors.textSecondary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: AppColors.mainColor, width: 1.5.w),
        ),
        prefixIcon: Icon(Icons.payment, color: AppColors.greyColor),
      ),
      items: OnRoadCubit.get(context).cashPaymentMethods?.map((method) => DropdownMenuItem(
        value: method,
        child: Row(
          children: [
            Icon(getIconFromName(method.icon) as IconData, color: AppColors.greyColor),
            SizedBox(
              width: 10.w,
            ),
            Text(method.name??"",style: TextStyles.font18Medium(
              context,
            ).copyWith(color: AppColors.textSecondary)),
          ],
        ),
      )).toList(),
      onChanged: (value) {
        OnRoadCubit.get(context).changeSelectedCashPaymentMethod(value!);
      },
      validator: (value) {
        if (value == null) {
          return 'الرجاء إدخال طريقة الدفع"';
        }
        return null;
      },
    );
  }
}
