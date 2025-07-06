import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/data/models/location_model/location_model.dart';
import 'package:geolocator/geolocator.dart';

import '../../../widgets/main_button.dart';
import 'jodsite_card.dart';
class DestinationsGroup extends StatefulWidget {
  final List<LocationModel> locations;
  final bool view;
  final String title;
  final double minDistance;
  final bool distanceValidation;
  const DestinationsGroup({super.key,required this.view,required this.locations,required this.title,required this.minDistance,required this.distanceValidation});

  @override
  State<DestinationsGroup> createState() => _DestinationsGroupState();
}

class _DestinationsGroupState extends State<DestinationsGroup> {

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
      child: SizedBox(
        height: 350.h,
        child:  Column(
          children: [
            Text(
              widget.title,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                fontFamily: "Almarai",
                color: AppColors.mainColor,
              ),
            ),
        SizedBox( height: 10.h),
            Expanded(
              child: Scrollbar(
                thickness: 6,
                radius: Radius.circular(10.r),
                thumbVisibility: true,
                child: ListView.builder(
                    itemCount: widget.locations.length,
                    itemBuilder: (context, index) {
                      return JobSiteInfo(
                        locationModel:widget.locations[index] ,
                        view: widget.view,
                        closest:(widget.locations.length==1)?true: (index == 0 && widget.minDistance<=4000),distanceValidation: widget.distanceValidation,);
                    }),
              ),
            ),
            MainButton(
              title: "إغلاق",
              width: 100.w,
              backgroundColor: AppColors.redColor,
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }
}
