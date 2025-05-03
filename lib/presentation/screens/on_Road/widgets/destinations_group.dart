import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/data/models/location_model/location_model.dart';
import 'package:fms/presentation/screens/take5/take5_step1.dart';
import 'package:geolocator/geolocator.dart';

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
  Future<void> findClosestLocation() async {
    Position position = await Geolocator.getCurrentPosition();
    double minDistance = double.infinity;
    int? index;

    for (int i = 0; i < widget.locations.length; i++) {
      double distance = Geolocator.distanceBetween(
        position.latitude,
        position.longitude,
        widget.locations[i].lat!,
        widget.locations[i].lng!,
      );
      if (distance < minDistance) {
        minDistance = distance;
        index = i;
      }
    }

    setState(() {
      closestIndex = index;
    });
  }
  List<LocationModel> sortedLocations = [];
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
      double distB = Geolocator.distanceBetween(
        currentPosition.latitude,
        currentPosition.longitude,
        b.lat!,
        b.lng!,
      );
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
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      child: SizedBox(
        height: 350.h,
        child:  Scrollbar(
          thickness: 6,
          radius: Radius.circular(10),
          thumbVisibility: true,
          child: ListView.builder(
              itemCount: sortedLocations.length,
              itemBuilder: (context, index) {
                return JobSiteInfo(locationModel:sortedLocations[index] ,view: widget.view, closest: index == 0,);
              }),
        ),
      ),
    );
  }
}
