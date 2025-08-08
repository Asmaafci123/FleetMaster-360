import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/presentation/screens/on_Road/widgets/trip_number.dart';
import '../../../../data/models/location_model/location_model.dart';
import '../../../helper.dart';
import 'destinations_widgets/destinations_group.dart';
import 'distance_time_trip.dart';
import 'destination.dart';
import 'divider.dart';

class TripInfo extends StatelessWidget {
  final double  distance;
  const TripInfo({super.key,required this.distance});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
      child: GestureDetector(
        onTap: () async{
          List<LocationModel> fromLocations = AppConstants.currentSubTrip?.fromLocations ?? [];
          print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
          print(fromLocations);
          print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
          List<LocationModel> toLocations = AppConstants.currentSubTrip?.toLocations ?? [];
          bool hasRemainingFromLocations = fromLocations.any((loc) =>
          loc.locationStatus ??
              false);
          if(hasRemainingFromLocations)
          {
            var result = await sortLocationsAndGetMinDistance(fromLocations );
            List<LocationModel> sortedList = result['sortedLocations'];  // أو result['sortedLocations'] لو استخدمت Map
            double minDist = result['minDistance'];
            showDialog(
                context: context,
                builder: (context) {
                  return Dialog(
                      backgroundColor: Color(0xFFf9f9f9),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
                      child: AppConstants.plant!=null?Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24.w,vertical: 30.h),
                        child: Text(AppConstants.plant?.address??"",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            fontFamily: "Almarai",
                          ),),
                      ):
                      DestinationsGroup(view: true,locations:sortedList ,title: "نقاط التحميل",minDistance: minDist));
                });
          }
          else
          {
            var result = await sortLocationsAndGetMinDistance(toLocations);
            List<LocationModel> sortedList = result['sortedLocations'];  // أو result['sortedLocations'] لو استخدمت Map
            double minDist = result['minDistance'];
            showDialog(
                context: context,
                builder: (context) {
                  return Dialog(
                      backgroundColor: Color(0xFFf9f9f9),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
                      child: AppConstants.plant!=null?Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24.w,vertical: 30.h),
                        child: Text(AppConstants.plant?.address??"",
                          style: TextStyles.font18Medium(
                            context,
                          ).copyWith(color: AppColors.primaryDark),),
                      ):
                      DestinationsGroup(view: true,locations:sortedList  ,title: "نقاط التسليم",minDistance:  minDist));
                });
          }
        },
        child: Card(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
          child: Container(
            height: 100.h,
            decoration: BoxDecoration(
                color: Color(0xFF2A2D40),
                borderRadius: BorderRadius.circular(10.r)),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Destination(),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          DistanceTimeTrip(
                            title:"الرحلة",
                            value:AppConstants.currentParentTrip?.tripId??"",
                          ),
                          SizedBox(
                            width: 15.w,
                          ),
                          TripInfoDivider(color: Colors.white,),
                          SizedBox(
                            width: 15.w,
                          ),
                          DistanceTimeTrip(
                            title: "المسافة",
                            value:  "${(distance/1000).toStringAsFixed(2)} كم",
                          ),
                          SizedBox(
                            width: 15.w,
                          ),
                          TripInfoDivider(color:Colors.white,),
                          SizedBox(
                            width: 15.w,
                          ),
                          DistanceTimeTrip(
                            title: "الوقت ",
                            value: "5 ساعات",
                          ),
                        ],
                      ),
                    ],
                  ),
                  Spacer(),
                  TripNumber()
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
