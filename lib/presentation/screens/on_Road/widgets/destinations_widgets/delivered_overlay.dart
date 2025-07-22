import 'package:flutter/material.dart';
import 'package:fms/core/utils/app_styles.dart';
class DeliveredOverlay extends StatelessWidget {
  const DeliveredOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.4),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Text(
          "تم التسليم بالكامل",
          style: TextStyles.font20Medium(
            context,
          ).copyWith(color: Colors.white),
        ),
      ),
    );
  }
}
