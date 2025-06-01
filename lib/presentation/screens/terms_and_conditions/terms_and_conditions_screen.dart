import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/presentation/screens/home/home_screen.dart';
import 'package:fms/presentation/widgets/custom_drawer.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_strings.dart';
import '../../../injection_container.dart';
import '../../../logic/terms_and_conditions/terms_and_conditions_cubit.dart';
import '../../../logic/terms_and_conditions/terms_and_conditions_state.dart';
import '../../../utilis/dialogs/loading_dialog.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../widgets/custom_app_bar.dart';
import '../notification/notification_screen.dart';
import '../truck_login/truck_login_screen.dart';

class TermsAndConditionsScreen extends StatefulWidget {
  final bool navigationFrom;
  final bool isAdmin;
  static const routeName = 'TermsAndConditionsScreen';

  const TermsAndConditionsScreen(
      {super.key, required this.navigationFrom, required this.isAdmin});

  @override
  State<TermsAndConditionsScreen> createState() =>
      _TermsAndConditionsScreenState();
}

class _TermsAndConditionsScreenState extends State<TermsAndConditionsScreen> {
  @override
  void initState() {
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   BlocProvider.of<TermsAndConditionsCubit>(context).getTermsAndConditions();
    // });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          sl<TermsAndConditionsCubit>()..getTermsAndConditions(),
      child: BlocConsumer<TermsAndConditionsCubit, TermsAndConditionsStates>(
        listener: (context, state) {
          if (state is GetTermsAndConditionsFail) {
            if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
              showMessageDialog(
                  context: context,
                  isSucceeded: false,
                  message: state.message,
                  onPressedOk: () {
                    // logOut(context);
                  });
            } else {
              showMessageDialog(
                context: context,
                isSucceeded: false,
                message: state.message,
                //onPressedOk: () => Navigator.pop(context),
              );
            }
          }
          if (state is GetTermsAndConditionsSuccess) {
            //  Navigator.of(context).pop();
          }

          if (state is AcceptTermsAndConditionsLoadingState) {
            loadingAlertDialog(context);
          }
          if (state is AcceptTermsAndConditionsErrorState) {
            if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
              showMessageDialog(
                  context: context,
                  isSucceeded: false,
                  message: state.message,
                  onPressedOk: () {
                    // logOut(context);
                  });
            } else {
              showMessageDialog(
                context: context,
                isSucceeded: false,
                message: state.message,
                onPressedOk: () => Navigator.pop(context),
              );
            }
          }
          if (state is AcceptTermsAndConditionsSuccessState) {
            Navigator.of(context).pop();
            if (widget.isAdmin) {
              Navigator.of(context).pushNamedAndRemoveUntil(
                  TruckSelectionScreen.routeName,
                  (Route<dynamic> route) => false);
            } else {
              Navigator.of(context).pushNamedAndRemoveUntil(
                  TripsScreen.routeName, (Route<dynamic> route) => false);
            }
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.white,
            drawer: CustomDrawer(
              isAdmin: widget.isAdmin,
            ),
            appBar: CustomAppBar(
                title: "الاحكام والشروط",
                onMenuPressed:()
                {
                  Scaffold.of(context).openDrawer();
                },
                onNotificationPressed: () {
                  Navigator.of(context)
                      .pushReplacementNamed(NotificationScreen.routeName);
                }),
            body: state is GetTermsAndConditionsLoading
                ? Scaffold(
                    backgroundColor: Color(0xFFF9F9F9),
                    body: Center(
                      child: CircularProgressIndicator(
                        color: AppColors.mainColor,
                      ),
                    ),
                  )
                : SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 10.h),
                      child: Column(
                        children: [
                          Text(
                            AppConstants.termsAndConditions ?? "",
                            style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w300,
                                color: Colors.black,
                                fontFamily: "Almarai"),
                          ),
                          widget.navigationFrom == false
                              ? Column(
                                  children: [
                                    Row(
                                      children: [
                                        Transform.scale(
                                          scale: 1.3,
                                          child: Checkbox(
                                            value: TermsAndConditionsCubit.get(
                                                    context)
                                                .agreeFlag,
                                            onChanged: (bool? value) {
                                              TermsAndConditionsCubit.get(
                                                      context)
                                                  .changeAgreeFlag(
                                                      value ?? false);
                                            },
                                            activeColor: AppColors.mainColor,
                                          ),
                                        ),
                                        Text(
                                          AppStrings.iAgree.tr(),
                                          style: TextStyle(
                                              fontFamily: "Almarai",
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w500),
                                        )
                                      ],
                                    ),
                                    SizedBox(
                                      height: 20.h,
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        if (TermsAndConditionsCubit.get(context)
                                                .agreeFlag ==
                                            true) {
                                          TermsAndConditionsCubit.get(context)
                                              .acceptTermsAndConditions(
                                            widget.isAdmin,
                                          );
                                        }
                                      },
                                      child: Container(
                                        height: 50.h,
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5.r),
                                            color: AppColors.mainColor),
                                        child: Center(
                                          child: Text(
                                            AppStrings.continueT.tr(),
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontFamily: "Almarai",
                                                fontWeight: FontWeight.w700,
                                                fontSize: 20.sp),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              : SizedBox()
                        ],
                      ),
                    ),
                  ),
          );
        },
      ),
    );
  }
}
