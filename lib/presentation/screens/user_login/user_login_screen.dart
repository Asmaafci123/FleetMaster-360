import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/thems/app_colors.dart';
import '../../../injection_container.dart';
import '../../../logic/user/user_cubit.dart';
import '../../../logic/user/user_state.dart';
import '../../../utilis/dialogs/loading_dialog.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/main_button.dart';
import '../../widgets/powered_by.dart';
import '../home/home_screen.dart';
import '../plant_maintenance_screen/plant_maintenance_screen.dart';
import '../terms_and_conditions/terms_and_conditions_screen.dart';
import '../truck_login/truck_login_screen.dart';

class UserLoginScreen extends StatefulWidget {
  final bool isAdmin;
  static const routeName = 'AdminLoginScreen';

  const UserLoginScreen({super.key, required this.isAdmin});

  @override
  State<UserLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<UserLoginScreen> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController userNameController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<UserCubit>(),
      child: BlocConsumer<UserCubit, UserStates>(
        listener: (context, state) {
          if (state is LoginUserLoading) {
            loadingAlertDialog(context);
          }
          if (state is LoginUserFail) {
            Navigator.pop(context);
            showMessageDialog(
                context: context, message: state.message, isSucceeded: false);
          }
          if (state is LoginUserSuccess) {
            Navigator.pop(context);
            if (widget.isAdmin) {
              UserCubit.get(context).getUserInfo();
            } else {
              if (AppConstants.termsAndConditionsAccept == true) {
                if( AppConstants.plantMaintenanceStartTime!=null)
                {
                  Navigator.of(context).pushNamedAndRemoveUntil(
                      PlantMaintenanceScreen.routeName, (Route<dynamic> route) => false);
                }
                else
                  {
                    Navigator.of(context).pushNamedAndRemoveUntil(
                        TripsScreen.routeName, (Route<dynamic> route) => false);
                  }
              } else {
                Navigator.of(context)
                    .pushNamed(TermsAndConditionsScreen.routeName, arguments: {
                  'navigationFrom': false,
                  'isAdmin': false,
                });
              }
            }
          }
          if (state is GetUserInfoLoading) {
            loadingAlertDialog(context);
          }
          if (state is GetUserInfoFail) {
            Navigator.pop(context);
            showMessageDialog(
                context: context, message: state.message, isSucceeded: false);
          }
          if (state is GetUserInfoSuccess) {
            Navigator.pop(context);
            if (AppConstants.termsAndConditionsAccept == true) {
              Navigator.of(context).pushNamedAndRemoveUntil(
                  TruckSelectionScreen.routeName,
                  (Route<dynamic> route) => false);
            } else {
              Navigator.of(context)
                  .pushNamed(TermsAndConditionsScreen.routeName, arguments: {
                'navigationFrom': false,
                'isAdmin': true,
              });
            }
          }
        },
        builder: (context, state) {
          var _cubit = UserCubit.get(context);
          return Scaffold(
            backgroundColor: AppColors.backgroundColor,
            body: SafeArea(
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
                        Center(
                          child: Container(
                              alignment: Alignment.center,
                              height: 180.w,
                              width: 180.w,
                              child: Image.asset(
                                AppAssets.appLogo,
                                fit: BoxFit.contain,
                              )),
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Text(
                          widget.isAdmin
                              ? "تسجيل دخول الأدمن"
                              : "تسجيل دخول السائق",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.mainColor,
                              fontFamily: "Almarai"),
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              MyTextFormField(
                                controller: _cubit.serialNumberController,
                                label: "Id".tr(),
                                errorText: _cubit.errorMessage ==
                                        "serial number isn't exit".tr()
                                    ? _cubit.errorMessage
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
                                controller: _cubit.passwordController,
                                label: "password".tr(),
                                errorText: _cubit.errorMessage ==
                                        "password is wrong".tr()
                                    ? _cubit.errorMessage
                                    : null,
                                obscureText: !_cubit.isTextVisible,
                                suffixOnPressed: () =>
                                    _cubit.changeTextVisibility(
                                        !_cubit.isTextVisible),
                                suffixIcon: !_cubit.isTextVisible
                                    ? Icons.visibility_off_outlined
                                    : Icons.remove_red_eye_outlined,
                                prefixIcon: Icons.lock_outline,
                                validator: (String? value) {
                                  if (value!.isEmpty)
                                    return AppStrings.required.tr();
                                  return null;
                                },
                              ),
                              SizedBox(
                                height: 60.h,
                              ),
                              MainButton(
                                onPressed: () {
                                  if (_formKey.currentState!.validate()) {
                                    _cubit.loginUser(widget.isAdmin);
                                  }
                                },
                                title: AppStrings.login.tr(),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TextButton(
                              onPressed: () {
                                // if (_cubit.userNumberController.text.isEmpty) {
                                //   showMessageDialog(
                                //     context: context,
                                //     message: AppStrings.enterUserId.tr(),
                                //     isSucceeded: false,
                                //   );
                                // } else {
                                //   _cubit.getUserDataForResetPassword();
                                // }
                              },
                              child: Text(
                                AppStrings.forgetPassword.tr(),
                                style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                    decoration: TextDecoration.underline,
                                    color: AppColors.greyColor,
                                    fontFamily: "Almarai"),
                              ),
                            ),
                          ],
                        ),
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
            ),
          );
        },
      ),
    );
  }
}
