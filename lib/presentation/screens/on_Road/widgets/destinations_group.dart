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
  const DestinationsGroup({super.key,required this.view,required this.locations});

  @override
  State<DestinationsGroup> createState() => _DestinationsGroupState();
}

class _DestinationsGroupState extends State<DestinationsGroup> {

  int? closestIndex;
  List<LocationModel> sortedLocations = [];
  double minDistance=double.maxFinite;
  Future<void> _sortLocationsByDistance() async {
    Position currentPosition = await Geolocator.getCurrentPosition();
    sortedLocations = [...widget.locations];
    sortedLocations.sort((a, b) {
      double distA = Geolocator.distanceBetween(
        currentPosition.latitude,
        currentPosition.longitude,
        a.lat!,
        a.lng!,
      );
      if(distA<minDistance)
        {
          minDistance=distA;
        }
      double distB = Geolocator.distanceBetween(
        currentPosition.latitude,
        currentPosition.longitude,
        b.lat!,
        b.lng!,
      );
      if(distB<minDistance)
      {
        minDistance=distB;
      }
      return distA.compareTo(distB);
    });

    setState(() {}); // لتحديث الواجهة بعد الفرز
  }

  @override
  void initState() {
    super.initState();
    _sortLocationsByDistance();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
      child: SizedBox(
        height: 350.h,
        child:  Column(
          children: [
            Expanded(
              child: Scrollbar(
                thickness: 6,
                radius: Radius.circular(10.r),
                thumbVisibility: true,
                child: ListView.builder(
                    itemCount: sortedLocations.length,
                    itemBuilder: (context, index) {
                      return JobSiteInfo(locationModel:sortedLocations[index] ,view: widget.view, closest:(sortedLocations.length==1)?true: (index == 0 && minDistance<=4000),);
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
