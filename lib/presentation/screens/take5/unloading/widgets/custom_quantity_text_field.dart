import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';

class CustomQuantityTextField extends StatelessWidget {
  final TextEditingController receivedQtyController;
  final String? amountErrorText;
  final Function(String)? onChanged;
  const CustomQuantityTextField(
      {super.key,
      required this.receivedQtyController,
      required this.amountErrorText,
      required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
        controller: receivedQtyController,
        decoration: InputDecoration(
          labelText: 'أدخل كمية المادة',
          labelStyle: TextStyles.font14Medium(
            context,
          ).copyWith(color: AppColors.darkGrey),
          border: const OutlineInputBorder(),
          filled: true,
          fillColor: Colors.white,
          prefixIcon:
              const Icon(Icons.local_shipping, color: AppColors.greyColor),
          suffix: Padding(
            padding: EdgeInsets.only(right: 8.w),
            child: Text("طن",
                style: TextStyles.font14Medium(
                  context,
                ).copyWith(color: AppColors.darkGrey)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
                color:
                    amountErrorText != null ? Colors.red : AppColors.mainColor,
                width: 2.0.w),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
                color: amountErrorText != null ? Colors.red : Colors.grey,
                width: 1.0.w),
          ),
          hintText:
              'مثال: ${AppConstants.take5dataModel?.locationQtyData?.remainingQty ?? 0} طن',
          hintStyle: TextStyles.font14Medium(
            context,
          ).copyWith(color: AppColors.darkGrey),
          errorStyle: TextStyles.font14Medium(
            context,
          ).copyWith(color: AppColors.redColor),
          errorText: amountErrorText, // عرض رسالة الخطأ
        ),
        style: TextStyles.font14Medium(
          context,
        ).copyWith(color: AppColors.primaryDark),
        keyboardType: TextInputType.number,
        onChanged: onChanged,
      validator: (String? value)
      {
        if (value == null || value.isEmpty) {
          return 'يرجى إدخال الكمية';
        }
        final double? enteredValue = double.tryParse(value);
        if (enteredValue == null) {
          return 'الكمية يجب أن تكون رقم';
        }
        if (enteredValue <= 0) {
          return 'الكمية يجب أن تكون أكبر من صفر';
        }
        final remainingQty = AppConstants.take5dataModel?.locationQtyData?.remainingQty;
        if (remainingQty != null) {
          // حول remainingQty إلى double قبل المقارنة
          final double maxQty = remainingQty.toDouble();
          if (enteredValue > maxQty) {
            return 'الكمية لا يمكن أن تتجاوز $maxQty طن';
          }
        }
        return null;
      },
    );
  }
}
