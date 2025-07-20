import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/logic/take5/take5_cubit.dart';
import 'package:fms/logic/take5/take5_state.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/thems/app_colors.dart';
import '../../../../data/data_sources/sqlite.dart';
import '../../../../data/models/location_model/location_model.dart';
import '../../take5/Step1/take5_step1.dart';
import 'custom_jobsite_card_headline_info.dart';
import 'custom_jobsite_card_info.dart';
import 'custom_jobsite_card_quantity_summary.dart';

class JobSiteInfo extends StatelessWidget {
  final bool view;
  final LocationModel locationModel;
  final bool closest;
  const JobSiteInfo({
    super.key,
    required this.locationModel,
    required this.view,
    required this.closest,
  });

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
                  if (locationModel.locationStatus != null) {
                    if (locationModel.locationStatus == false) {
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
                      cubit.saveSelectedLocation(locationModel);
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
                color: locationModel.locationStatus == false
                    ? Colors.grey.shade300
                    : Colors.white,
                elevation: 10,
                margin: EdgeInsets.symmetric(horizontal: 2.w, vertical: 8.h),
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomJobSiteCardInfo(
                        value: locationModel.customerName,
                        icon: Icon(Icons.person_outline_outlined,color: AppColors.darkGrey,),
                      ),
                      SizedBox(height: 4.h),
                      CustomJobSiteCardInfo(
                        value: locationModel.address,
                        icon: Icon(Icons.location_on_outlined,color:AppColors.darkGrey,),
                      ),
                      SizedBox(height: 8.h),
                      ...((locationModel.customerPhoneNumber ?? "").split(","))
                          .map((phone) => GestureDetector(
                                onTap: () async {
                                  var phoneNumber = 'tel:+2$phone';
                                  if (await canLaunchUrl(
                                      Uri.parse(phoneNumber))) {
                                    await launchUrl(Uri.parse(phoneNumber));
                                  } else {
                                    print('Could not launch phone call');
                                  }
                                },
                                child: CustomJobSiteCardInfo(
                                  value: phone,
                                  icon: Icon(Icons.phone_rounded ,color:AppColors.darkGrey,),
                                ),
                              )),
                      const Divider(
                        color: AppColors.greyColor,
                        thickness: 0.35,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomJobSiteCardHeadlineInfo(
                                  value: "الحمولة",
                                  icon: SvgPicture.asset(
                                    'assets/images/material.svg',
                                  ),
                                ),
                                Text(
                                  locationModel.materialType ?? "",
                                  style: TextStyles.font18Medium(
                                    context,
                                  ).copyWith(color: AppColors.textPrimary),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 5.w,
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomJobSiteCardHeadlineInfo(
                                  value: "الكمية الكلية",
                                  icon: SvgPicture.asset(
                                    'assets/images/material.svg',
                                  ),
                                ),
                                Text(
                                  "${locationModel.qty} طن",
                                  style: TextStyles.font18Medium(
                                    context,
                                  ).copyWith(color: AppColors.textPrimary),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8.h),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LinearProgressIndicator(
                              value: (locationModel.qty != null &&
                                      locationModel.qty == 0 &&
                                      receivedQty == 0)
                                  ? 0
                                  : (receivedQty / locationModel.qty!)
                                      .clamp(0.0, 1.0),
                              backgroundColor: Colors.grey[300],
                              color: Colors.green,
                              minHeight: 6.h,
                              borderRadius: BorderRadius.circular(10.r)),
                          SizedBox(height: 5.h),
                          CustomJobSiteCardQuantitySummary(receivedQty: receivedQty, remainQty: remainQty,),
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
                          style: TextStyles.font20Medium(
                            context,
                          ).copyWith(color: Colors.white),
                        ),
                      ),
                    )
                  : SizedBox(),
              if (locationModel.locationStatus == false)
                Positioned.fill(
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
                ),
            ],
          ),
        );
      },
    );
  }
}
