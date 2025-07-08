import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/presentation/widgets/custom_text_field.dart';

class LoginForm extends StatelessWidget {
  final GlobalKey<FormState>  formKey ;
  final TextEditingController userNameController;
  final TextEditingController passwordController;
  final  bool isTextVisible;
  final  String errorMessage;
  final void Function()? suffixOnPressed;
  const LoginForm({super.key,required this.formKey,
    required this.userNameController,
    required this.passwordController,
    required this.isTextVisible,
  required this.errorMessage,
  required this.suffixOnPressed});

  @override
  Widget build(BuildContext context) {
    return  Form(
      key: formKey,
      child: Column(
        children: [
          MyTextFormField(
            controller:userNameController,
            label: "Id".tr(),
            errorText: errorMessage ==
                "serial number isn't exit".tr()
                ? errorMessage
                : null,
            prefixIcon: Icons.person_outline_sharp,
            inputFormatters: [
              FilteringTextInputFormatter.allow(
                  RegExp("[0-9]")),
            ],
            validator: (String? value) {
              if (value!.isEmpty) {
                return AppStrings.required.tr();
              }
              return null;
            },
            keyboardType: TextInputType.number,
          ),
          MyTextFormField(
            controller: passwordController,
            label: "password".tr(),
            errorText:errorMessage ==
                "password is wrong".tr()
                ? errorMessage
                : null,
            obscureText: !isTextVisible,
            suffixOnPressed:suffixOnPressed,
            suffixIcon: !isTextVisible
                ? Icons.visibility_off_outlined
                : Icons.remove_red_eye_outlined,
            prefixIcon: Icons.lock_outline,
            validator: (String? value) {
              if (value!.isEmpty) {
                return AppStrings.required.tr();
              }
              return null;
            },
          ),
          SizedBox(
            height: 60.h,
          ),

        ],
      ),
    );
  }
}
