import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/data/models/location_model/location_model.dart';
import 'package:fms/presentation/screens/on_Road/widgets/destinations_widgets/custom_jobsite_card_headline_info.dart';
import 'package:fms/presentation/screens/on_Road/widgets/destinations_widgets/custom_jobsite_card_info.dart';
import 'package:fms/presentation/screens/on_Road/widgets/destinations_widgets/custom_jobsite_card_quantity_summary.dart';
import 'package:url_launcher/url_launcher.dart';
class CustomJobSiteCard extends StatelessWidget {
  final bool view;
  final LocationModel locationModel;
  final bool closest;
  final double receivedQty;
  final double remainQty;
  const CustomJobSiteCard({super.key,required this.locationModel,required this.closest,required this.view,required this.remainQty,required this.receivedQty});

  @override
  Widget build(BuildContext context) {
    return  Card(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
          side:closest
              ? BorderSide(
            color: Colors.green,
          )
              : BorderSide.none),
      color: locationModel.locationStatus == false
          ? Colors.grey.shade300
          : Colors.white,
      elevation: 10,
      margin:
      EdgeInsets.symmetric(horizontal: 2.w, vertical: 8.h),
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: 10.w, vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomJobSiteCardInfo(
              value: locationModel.customerName,
              icon: Icon(
                Icons.person_outline_outlined,
                color: AppColors.darkGrey,
              ),
            ),
            SizedBox(height: 4.h),
            CustomJobSiteCardInfo(
              value:locationModel.address,
              icon: Icon(
                Icons.location_on_outlined,
                color: AppColors.darkGrey,
              ),
            ),
            SizedBox(height: 8.h),
            ...((locationModel.customerPhoneNumber ?? "")
                .split(","))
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
                icon: Icon(
                  Icons.phone_rounded,
                  color: AppColors.darkGrey,
                ),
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
                        : (receivedQty /
                        locationModel.qty!)
                        .clamp(0.0, 1.0),
                    backgroundColor: Colors.grey[300],
                    color: Colors.green,
                    minHeight: 6.h,
                    borderRadius: BorderRadius.circular(10.r)),
                SizedBox(height: 5.h),
                CustomJobSiteCardQuantitySummary(
                  receivedQty: receivedQty,
                  remainQty: remainQty,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
