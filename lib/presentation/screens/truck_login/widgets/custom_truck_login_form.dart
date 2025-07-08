import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/presentation/widgets/custom_text_field.dart';
import 'custom_drop_down_truck_collection.dart';

class CustomTruckLoginForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController phoneNumberController;
  final String errorMessage;
  const CustomTruckLoginForm(
      {super.key,
      required this.formKey,
      required this.phoneNumberController,
      required this.errorMessage});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          MyTextFormField(
            controller: phoneNumberController,
            label: "رقم الموبيل",
            errorText: errorMessage == "phone number isn't exit".tr()
                ? errorMessage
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
          SizedBox(height: 10.h),
          CustomDropDownTruckCollection(),
          SizedBox(height: 16.h),
        ],
      ),
    );
  }
}
