import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/data/models/sub_trip/sub_trip.dart';
import 'package:fms/presentation/screens/on_Road/widgets/destinations_widgets/jodsite_card.dart';
class FromToJobSites extends StatefulWidget {
  final SubTripModel? subTripModel;
  const FromToJobSites({super.key,required this.subTripModel});

  @override
  State<FromToJobSites> createState() => _FromToJobSitesState();
}

class _FromToJobSitesState extends State<FromToJobSites> {
  final ScrollController _scrollController = ScrollController();
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Scrollbar(
        thickness: 6,
        radius: Radius.circular(10.r),
        thumbVisibility: true,
        controller: _scrollController,
        child: SingleChildScrollView(
            controller: _scrollController,
            child: Padding(
              padding: EdgeInsets.only(left: 5.w),
              child: Column(
                children: [
                  (widget.subTripModel?.fromLocations !=
                      null &&
                      widget.subTripModel!.fromLocations!
                          .isNotEmpty)
                      ? Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10.h),
                      Text(
                        'نقاط التحميل ( ${widget.subTripModel?.fromLocations?.length} )',
                        style: TextStyles.font20Medium(
                          context,
                        ).copyWith(
                            color:
                            AppColors.textPrimary),
                      ),
                      SizedBox(height: 5.h),
                      Column(
                        children: widget.subTripModel!
                            .fromLocations!
                            .map((fromLocation) =>
                            IntrinsicHeight(
                              child: Row(
                                crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,
                                children: [
                                  Column(
                                    children: [
                                      CircleAvatar(
                                        radius: 6.r,
                                        backgroundColor:
                                        AppColors
                                            .primaryColor,
                                      ),
                                      Expanded(
                                        child:
                                        Container(
                                          width: 2,
                                          color: AppColors
                                              .primaryColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Flexible(
                                    //width: 300.w,
                                    child: JobSiteInfo(
                                        locationModel:
                                        fromLocation,
                                        view: true,
                                        closest:
                                        false),
                                  ),
                                ],
                              ),
                            ))
                            .toList(),
                      ),
                    ],
                  )
                      : SizedBox(),
                  (widget.subTripModel?.toLocations != null &&
                      widget.subTripModel!.toLocations!
                          .isNotEmpty)
                      ? Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10.h),
                      Text(
                        'نقاط التسليم ( ${widget.subTripModel?.toLocations?.length} )',
                        style: TextStyles.font20Medium(
                          context,
                        ).copyWith(
                            color:
                            AppColors.textPrimary),
                      ),
                      SizedBox(height: 5.h),
                      Column(
                        children:
                        widget.subTripModel!
                            .toLocations!
                            .map(
                                (toLocation) =>
                                IntrinsicHeight(
                                  child: Row(
                                    crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,
                                    children: [
                                      Column(
                                        children: [
                                          CircleAvatar(
                                              radius: 6.r,
                                              backgroundColor: AppColors.primaryColor),
                                          Expanded(
                                            child:
                                            Container(width: 2, color: AppColors.primaryColor),
                                          ),
                                        ],
                                      ),
                                      Flexible(
                                        //width: 300.w,
                                        child:
                                        JobSiteInfo(
                                          locationModel:
                                          toLocation,
                                          view:
                                          true,
                                          closest:
                                          false,
                                        ),
                                      ),
                                    ],
                                  ),
                                ))
                            .toList(),
                      ),
                    ],
                  )
                      : SizedBox(),
                ],
              ),
            )),
      ),
    );
  }
}
