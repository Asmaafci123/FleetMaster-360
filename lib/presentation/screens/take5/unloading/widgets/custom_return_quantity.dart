import 'package:flutter/material.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
class CustomReturnQuantity extends StatelessWidget {
  final bool value;
  final void Function(bool?)? onChanged;
  const CustomReturnQuantity({super.key,required this.value,required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Checkbox(
          value:value,
          onChanged:onChanged,
          activeColor: AppColors.mainColor,
          checkColor: Colors.white,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          visualDensity: const VisualDensity(horizontal: -4, vertical: 2),
          fillColor:
          MaterialStateProperty.resolveWith<Color>(
                  (Set<MaterialState> states) {
                if (states
                    .contains(MaterialState.selected)) {
                  return AppColors.mainColor;
                }
                return Colors.white;
              }),
        ),
        Expanded(
          child: Text(
            'باقى الكمية مرتجع',
            style:TextStyles.font20Medium(
              context,
            ).copyWith(color: AppColors.textPrimary),
          ),
        ),
      ],
    );
  }
}
