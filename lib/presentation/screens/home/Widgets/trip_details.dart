import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/presentation/screens/home/Widgets/headline.dart';
import 'package:fms/presentation/screens/home/Widgets/trip_card.dart';

import '../../../../core/thems/app_colors.dart';

class TripDetails extends StatelessWidget {
  const TripDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(0.w,5.h, 8.w,10.h),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HomeHeadline(),
          SizedBox(
            height: 40.h,
          ),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  width: 2,
                  color: AppColors.greyColor,
                  height: 3*190,
                ),
               Spacer(),
                Column(
                  children: List.generate(3,(index)=>Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      SizedBox(
                        width: 310.w,
                        child: Card(
                            elevation: 10,
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            )
                        ),
                      ),
                      SizedBox(
                        width: 310.w,
                        child: Column(
                          children: [
                            TripCard(),
                            index<=1?SizedBox(
                              height: 10.h,
                            ):SizedBox(),
                          ],
                        ),
                      ),
                      Positioned(
                          top: -5,
                          right: -20,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Stack(
                                alignment:Alignment.center,
                                children: [
                                  Image(
                                    image: AssetImage("assets/images/tennis.png"),
                                    width: 80,fit: BoxFit.cover,color: AppColors.redColor,),
                                  Positioned(
                                      right: 46,
                                      child: Icon(Icons.fire_truck_outlined,color: Colors.white,
                                        size: 20.sp,
                                      ))
                                ],
                              ),
                              Container(
                                height: 100,
                                width: 0.5,
                                color: AppColors.greyColor,
                              ),
                            ],
                          )),

                    ],
                  )),
                )
              ],
            ),
          )

        ],
      ),
    );
  }
}
