import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/logic/take5/take5_cubit.dart';
import 'package:fms/logic/take5/take5_state.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/thems/app_colors.dart';
import '../../../../data/data_sources/sqlite.dart';
import '../../../../data/models/location_model/location_model.dart';
import '../../take5/take5_step1.dart';

class JobSiteInfo extends StatelessWidget {
  final bool view;
  final LocationModel locationModel;
  final bool closest;
  final bool distanceValidation;
  const JobSiteInfo(
      {super.key,
      required this.locationModel,
      required this.view,
      required this.closest,
      required this.distanceValidation});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<Take5Cubit, Take5States>(
      listener: (context, state) {
        if (state is SaveStep1StartTimeSuccess) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            Take5Step1Screen.routeName,
            (Route<dynamic> route) => false,
          );
        }
        if (state is SaveSelectedLocationSuccess) {
          Take5Cubit.get(context).saveStartTimeStep1();
        }
      },
      builder: (context, state) {
        var cubit = Take5Cubit.get(context);
        double? remainQty = locationModel.remainqty;
        double? receivedQty =
            (locationModel.qty ?? 0) - (locationModel.remainqty ?? 0);
        return GestureDetector(
          onTap: view == false
              ? () async {
                  LocationPermission permission =
                      await Geolocator.checkPermission();
                  if (permission == LocationPermission.denied) {
                    permission = await Geolocator.requestPermission();
                    if (permission == LocationPermission.denied) {
                      print("Location permission denied.");
                      return;
                    }
                  }
                  Position? currentLocation =
                      await Geolocator.getCurrentPosition();
                  double distance = Geolocator.distanceBetween(
                    currentLocation.latitude,
                    currentLocation.longitude,
                    locationModel.lat!,
                    locationModel.lng!,
                  );
                  if (locationModel.locationStatus!= null) {
                    if (locationModel.locationStatus ==false) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "تم استهلاك الكمية بالكامل ولا توجد كمية متبقية.",
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              fontFamily: "Almarai",
                            ),
                          ),
                          backgroundColor:
                              Colors.orange, // أو أي لون مناسب للتنبيه
                        ),
                      );
                    } else {
                      if(distanceValidation==false)
                        {
                          cubit.saveSelectedLocation(locationModel);
                        }
                   else
                     {
                       if (distance < 4000) {
                         cubit.saveSelectedLocation(locationModel);
                       } else {
                         ScaffoldMessenger.of(context).showSnackBar(
                           SnackBar(
                             content: Text(
                                 "أنت بعيد عن الموقع المحدد بمسافة اكتر 4 كيلومتر تقريبًا.",
                                 style: TextStyle(
                                     fontSize: 16.sp,
                                     fontWeight: FontWeight.w600,
                                     color: Colors.white,
                                     fontFamily: "Almarai")),
                             backgroundColor: AppColors.redColor,
                           ),
                         );
                       }
                     }
                    }
                  }
                }
              : null,
          child: Stack(
            children: [
              Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: closest
                        ? BorderSide(
                            color: Colors.green,
                          )
                        : BorderSide.none),
                color:locationModel.locationStatus==false
                    ? Colors.grey.shade300 // لون رمادي عند النفاد
                    : Colors.white,
                elevation: 10,
                margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        locationModel.customerName ?? "_",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          fontFamily: "Almarai",
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text("📍 ${locationModel.address}",
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.grey[700],
                            fontWeight: FontWeight.w700,
                            fontFamily: "Almarai",
                          )),
                      SizedBox(height: 8.h),
                      ...((locationModel.customerPhoneNumber ?? "").split(","))
                          .map((phone) => GestureDetector(
                                onTap: () async {
                                  const phoneNumber =
                                      'tel:+201026751344';
                                  if (await canLaunchUrl(
                                      Uri.parse(phoneNumber))) {
                                    await launchUrl(Uri.parse(phoneNumber));
                                  } else {
                                    print('Could not launch phone call');
                                  }
                                },
                                child: Row(
                                  children: [
                                    Icon(Icons.phone,
                                        size: 16, color: Colors.green),
                                    SizedBox(width: 6),
                                    Text(phone,
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          fontFamily: "Almarai",
                                        )),
                                  ],
                                ),
                              )),
                      Divider(
                        color: AppColors.greyColor,
                        thickness: 0.35,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            flex: 2,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("📦 المادة: ",
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: "Almarai",
                                    )),
                                Text(locationModel.materialType ?? "",
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "Almarai",
                                    )),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("🔢 الكمية الكلية: ",
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w500,
                                      fontFamily: "Almarai",
                                    )),
                                Text("${locationModel.qty} طن",
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "Almarai",
                                    )),
                              ],
                            ),
                          ),
                        ],
                      ),
                       SizedBox(height: 8.h),
                      //
                      // ✅ شريط التقدم
                      // if (locations[index].remainingQty != null)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LinearProgressIndicator(
                              value:(locationModel.qty != null && locationModel.qty == 0 && receivedQty == 0) ?0:(receivedQty / locationModel.qty!)
                                  .clamp(0.0, 1.0),
                              // value: (10 / locationModel.qty!).clamp(0.0, 1.0),
                              backgroundColor: Colors.grey[300],
                              color: Colors.green,
                              minHeight: 6.h,
                              borderRadius: BorderRadius.circular(10.r)),
                          SizedBox(height: 5.h),
                          Text(
                            // "تم التسليم: ${locations[index].qty! - locations[index].remainingQty!} طن | المتبقي: ${locations[index].remainingQty!.toStringAsFixed(1)} طن",
                            "تم التسليم: $receivedQty طن  |  المتبقي: $remainQty طن",
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: Colors.grey[700],
                              fontWeight: FontWeight.w600,
                              fontFamily: "Almarai",
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              closest
                  ? Positioned(
                      top: 0,
                      left: 0,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(15),
                            bottomRight: Radius.circular(15),
                          ),
                        ),
                        padding: EdgeInsets.symmetric(
                            horizontal: 8.w, vertical: 4.h),
                        child: Text(
                          "الأقرب لموقعك",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                            fontFamily: "Almarai",
                          ),
                        ),
                      ),
                    )
                  : SizedBox(),
              if (locationModel.locationStatus==false)
                Positioned.fill(
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(
                      "تم التسليم بالكامل",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold,
                        fontFamily: "Almarai",
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
