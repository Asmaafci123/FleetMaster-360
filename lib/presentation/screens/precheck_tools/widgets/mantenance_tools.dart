import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import '../../../../core/thems/app_colors.dart';
class MaintenanceTools extends StatelessWidget {
  final List<List<String>> categories;
  const MaintenanceTools({super.key,required this.categories});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "المفروض يكون معك هذه المعدات قبل التحرك 🚛",
          style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16.sp,
              fontFamily: "Almarai",
              //  height: .5.h,
              color: Colors.black),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 16.h),
        StaggeredGrid.count(
          crossAxisCount: 2, // 2 أعمدة
          mainAxisSpacing: 4,
          crossAxisSpacing: 4,
          children: List.generate(2, (index) {
            return StaggeredGridTile.count(
              crossAxisCellCount: 1,
               mainAxisCellCount: 3,
              // mainAxisCellCount:5,
              child: TweenAnimationBuilder(
                duration: Duration(milliseconds: 1000 + (index * 200)),
                curve: Curves.easeOut,
                tween: Tween<double>(begin: 0, end: 1),
                builder: (context, double value, child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, (1 - value) * 50),
                      child: child,
                    ),
                  );
                },
                child: Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  elevation: 10,
                  child: Padding(
                    padding:  EdgeInsets.fromLTRB(8.w,10.h, 8.w, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text("🔧 معدات الصيانة",
                            style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w800,
                                color: Colors.black,
                                fontFamily: "Almarai")),
                        SizedBox(height: 4.h),
                        Divider(),
                        SizedBox(height: 8.h),
                        ...categories[index].map((item) => Padding(
                          padding:
                          const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              Icon(Icons.check_circle_outline,
                                  color: Colors.green, size: 16.sp),
                              SizedBox(width: 6.w),
                              Expanded(
                                child: Text(
                                  item,
                                  style: TextStyle(
                                      fontSize: 12.sp,
                                      fontWeight:
                                      FontWeight.normal,
                                      color: Colors.black,
                                      fontFamily: "Almarai"),
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        )),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ),

      ],
    );
  }
}
