import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/presentation/screens/user_login/widgets/reset_password_button.dart';
import 'package:fms/presentation/widgets/powered_by.dart';
import 'custom_login_body.dart';
import 'custom_logo.dart';

class LoginViewBody extends StatefulWidget {
  final bool isAdmin;

  const LoginViewBody({super.key, required this.isAdmin});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 40.h,
                ),
                const CustomLogo(),
                SizedBox(
                  height: 20.h,
                ),
                Text(
                  widget.isAdmin ? "تسجيل دخول الأدمن" : "تسجيل دخول السائق",
                  textAlign: TextAlign.center,
                  style: TextStyles.font24Medium(
                    context,
                  ).copyWith(color: AppColors.primaryDark),
                ),
                SizedBox(
                  height: 20.h,
                ),
                CustomLoginBody(isAdmin:widget.isAdmin, formKey: _formKey,),
                SizedBox(
                  height: 20.h,
                ),
                const ResetPasswordButton(),
                const Spacer(),
                const Center(child: PoweredByCEMEX()),
                SizedBox(
                  height: 10.h,
                ),
              ],
            ),
          ),
        )
      ]),
    );
  }
}
