import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/logic/home/home_cubit.dart';
import 'package:fms/logic/home/home_states.dart';
import 'package:fms/presentation/screens/selected_sub_trip/widgets/location.dart';
import 'package:fms/presentation/screens/selected_sub_trip/widgets/trip_info.dart';
import 'package:fms/presentation/widgets/main_button.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/thems/app_colors.dart';
import '../../../injection_container.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../widgets/custom_app_bar.dart';
import '../fuel/fuel_screen.dart';
import '../precheck_tools/precheck_tools_screen.dart';

class TripDetailsPage extends StatefulWidget {
  final int tripId;
  static const routeName = 'TripDetailsPage';
  const TripDetailsPage({super.key, required this.tripId});

  @override
  State<TripDetailsPage> createState() => _TripDetailsPageState();
}

class _TripDetailsPageState extends State<TripDetailsPage> {
  List<bool?> answers = List.filled(3, null);
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<HomeCubit>()..getSubTripDetails(widget.tripId),
      child: BlocConsumer<HomeCubit, HomeStates>(
        listener: (context, state) {
          if (state is GetSubTripDetailsFail) {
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
        },
        builder: (context, state) {
          var _cubit = HomeCubit.get(context);
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: CustomAppBar(
                title: "تفاصيل الرحلة",
                onMenuPressed: () {},
                onNotificationPressed: () {}),
            body: (state is GetSubTripDetailsLoading ||
                    _cubit.subTripModel == null)
                ? Scaffold(
                    backgroundColor: Color(0xFFF9F9F9),
                    body: Center(
                      child: CircularProgressIndicator(
                        color: AppColors.mainColor,
                      ),
                    ),
                  )
                : Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TripInfoWidget(subTripModel: _cubit.subTripModel!),
                        Flexible(flex: 1, child: SizedBox(height: 5.h)),
                        Text(
                            'الوجهات (${_cubit.subTripModel?.toLocations?.length})',
                            style: TextStyle(
                                fontSize: 22.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.mainColor,
                                fontFamily: "Almarai")),
                        SizedBox(height: 5.h),
                        Flexible(
                          flex: 13,
                          child: Scrollbar(
                            thumbVisibility: true, // يظهر دائمًا
                            thickness: 6, // سمك المؤشر
                            radius: Radius.circular(12.r),
                            child: ListView.builder(
                                physics: BouncingScrollPhysics(),
                                shrinkWrap: true,
                                itemCount:
                                    _cubit.subTripModel?.toLocations?.length,
                                itemBuilder: (context, index) {
                                  return LocationWidget(
                                      location: _cubit
                                          .subTripModel!.toLocations![index]);
                                }),
                          ),
                        ),
                        Spacer(),
                        MainButton(
                          title: _cubit.subTripModel?.status ==
                                  AppStrings.pendingStatus.tr()
                              ? "ابدا الرحلة"
                              : "تابع تنفيذ الرحلة",
                          // onPressed: () {
                          //   showDialog(
                          //     context: context,
                          //     barrierDismissible: true,
                          //     builder: (context) {
                          //       return StatefulBuilder(
                          //         builder: (context, setState) {
                          //           return AlertDialog(
                          //             backgroundColor: Colors.white,
                          //             title: Center(
                          //               child: Text(
                          //                 "استبيان الحالة الصحية",
                          //                 style: TextStyle(
                          //                   fontSize: 18.sp,
                          //                   fontWeight: FontWeight.w700,
                          //                   color: AppColors.mainColor,
                          //                   fontFamily: "Almarai",
                          //                 ),
                          //               ),
                          //             ),
                          //             content: SizedBox(
                          //               width: double.maxFinite,
                          //               child: Column(
                          //                 mainAxisSize: MainAxisSize
                          //                     .min, // يمنع التمدد الزائد
                          //                 children: [
                          //                   SizedBox(
                          //                     height: 20.h,
                          //                   ),
                          //                   Row(
                          //                     children: [
                          //                       Spacer(),
                          //                       Text("نعم",
                          //                           style: TextStyle(
                          //                               fontSize: 16.sp,
                          //                               fontWeight:
                          //                                   FontWeight.w600,
                          //                               color: Colors.black,
                          //                               fontFamily: "Almarai")),
                          //                       SizedBox(width: 28.w),
                          //                       Text("لا",
                          //                           style: TextStyle(
                          //                               fontSize: 16.sp,
                          //                               fontWeight:
                          //                                   FontWeight.w600,
                          //                               color: Colors.black,
                          //                               fontFamily: "Almarai")),
                          //                       SizedBox(width: 18.w),
                          //                     ],
                          //                   ),
                          //                   SizedBox(height: 10.h),
                          //                   ListView.separated(
                          //                     shrinkWrap:
                          //                         true, // حل المشكلة الرئيسية
                          //                     physics:
                          //                         NeverScrollableScrollPhysics(), // يمنع التمرير داخل الحوار
                          //                     separatorBuilder:
                          //                         (context, index) =>
                          //                             SizedBox(height: 12.h),
                          //                     itemCount: 3,
                          //                     itemBuilder: (context, index) {
                          //                       return Row(
                          //                         children: [
                          //                           Expanded(
                          //                             flex: 15,
                          //                             child: Text(
                          //                               "${index + 1}.هل تناولت اي ادوية دون الرجوع الي الادارة الطبية ؟ ",
                          //                               style: TextStyle(
                          //                                 fontSize: 16.sp,
                          //                                 fontWeight:
                          //                                     FontWeight.w700,
                          //                                 color: Colors.black,
                          //                                 fontFamily: "Almarai",
                          //                               ),
                          //                               maxLines: 8,
                          //                             ),
                          //                           ),
                          //                           Spacer(),
                          //                           Checkbox(
                          //                             checkColor: Colors
                          //                                 .green, // لون علامة الصح
                          //                             fillColor:
                          //                                 MaterialStateProperty
                          //                                     .resolveWith<
                          //                                         Color>(
                          //                               (states) {
                          //                                 return Colors
                          //                                     .white; // اللون الداخلي دائماً أبيض
                          //                               },
                          //                             ),
                          //                             side:
                          //                                 MaterialStateBorderSide
                          //                                     .resolveWith(
                          //                               (states) {
                          //                                 if (answers[index] ==
                          //                                     true) {
                          //                                   return BorderSide(
                          //                                       color: Colors
                          //                                           .green,
                          //                                       width:
                          //                                           2.0); // تغيير لون الحدود عند التحديد
                          //                                 }
                          //                                 return BorderSide(
                          //                                     color:
                          //                                         Colors.grey,
                          //                                     width:
                          //                                         1.0); // لون الحدود الافتراضي
                          //                               },
                          //                             ),
                          //                             value: answers[index] ==
                          //                                 true,
                          //                             onChanged: (value) {
                          //                               setState(() {
                          //                                 answers[index] =
                          //                                     true; // تسجيل "نعم"
                          //                               });
                          //                             },
                          //                           ),
                          //                           // SizedBox(width: 10.w),
                          //                           Checkbox(
                          //                             checkColor: AppColors
                          //                                 .redColor, // لون علامة الصح
                          //                             fillColor:
                          //                                 MaterialStateProperty
                          //                                     .resolveWith<
                          //                                         Color>(
                          //                               (states) {
                          //                                 return Colors
                          //                                     .white; // اللون الداخلي دائماً أبيض
                          //                               },
                          //                             ),
                          //                             side:
                          //                                 MaterialStateBorderSide
                          //                                     .resolveWith(
                          //                               (states) {
                          //                                 if (answers[index] ==
                          //                                     false) {
                          //                                   return BorderSide(
                          //                                       color: AppColors
                          //                                           .redColor,
                          //                                       width:
                          //                                           2.0); // تغيير لون الحدود عند التحديد
                          //                                 }
                          //                                 return BorderSide(
                          //                                     color:
                          //                                         Colors.grey,
                          //                                     width:
                          //                                         1.0); // لون الحدود الافتراضي
                          //                               },
                          //                             ),
                          //                             value: answers[index] ==
                          //                                 false,
                          //                             onChanged: (value) {
                          //                               setState(() {
                          //                                 answers[index] =
                          //                                     false; // تسجيل "لا"
                          //                               });
                          //                             },
                          //                           ),
                          //                         ],
                          //                       );
                          //                     },
                          //                   ),
                          //                 ],
                          //               ),
                          //             ),
                          //             actions: [
                          //               TextButton(
                          //                 onPressed: () =>
                          //                     Navigator.pop(context),
                          //                 child: Text("إلغاء",
                          //                     style: TextStyle(
                          //                       fontSize: 16.sp,
                          //                       fontWeight: FontWeight.w600,
                          //                       color: Colors.black,
                          //                       fontFamily: "Almarai",
                          //                     )),
                          //               ),
                          //               ElevatedButton(
                          //                 onPressed: () {},
                          //                 style: ElevatedButton.styleFrom(
                          //                   backgroundColor: Colors
                          //                       .green, // تغيير لون الخلفية
                          //                   padding: EdgeInsets.symmetric(
                          //                       horizontal: 24.w,
                          //                       vertical: 10
                          //                           .h), // تخصيص الحواف الداخلية
                          //                   shape: RoundedRectangleBorder(
                          //                     borderRadius:
                          //                         BorderRadius.circular(
                          //                             12.r), // زوايا مستديرة
                          //                   ),
                          //                 ),
                          //                 child: Text(
                          //                   "تأكيد",
                          //                   style: TextStyle(
                          //                     fontSize: 16.sp,
                          //                     fontWeight: FontWeight.w600,
                          //                     color: Colors.white,
                          //                     fontFamily: "Almarai",
                          //                   ),
                          //                 ),
                          //               ),
                          //             ],
                          //           );
                          //         },
                          //       );
                          //     },
                          //   );
                          // },
                          onPressed: () {
                            // Navigator.pushNamed(
                            //     context, PreCheckToolsScreen.routeName);
                            Navigator.pushNamed(
                                context, FuelScreen.routeName);
                          },
                        )
                      ],
                    ),
                  ),
          );
        },
      ),
    );
  }
}
