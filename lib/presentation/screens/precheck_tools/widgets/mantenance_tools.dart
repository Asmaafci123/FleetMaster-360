import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';

import '../../../../data/models/question_model/question_model.dart';

class MaintenanceTools extends StatelessWidget {
  final List<QuestionModel> tools;
  const MaintenanceTools({super.key, required this.tools});

  @override
  Widget build(BuildContext context) {
    int mid = (tools.length / 2).ceil(); // التقريب للأعلى لو عدد فردي

    List<List<QuestionModel>> toolsGrid = tools.length > 10
        ? [
            tools.sublist(0, mid),
            tools.sublist(mid),
          ]
        : [tools];
    return toolsGrid.isEmpty
        ? Center(
            child: Text("لا توجد أدوات أمان أو عِدة حالياً",
                style: TextStyles.font20Regular(
                  context,
                ).copyWith(color: AppColors.primaryDark)))
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "المفروض يكون معك هذه المعدات قبل التحرك 🚛",
                style: TextStyles.font18Medium(
                  context,
                ).copyWith(color: AppColors.primaryDark),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16.h),
              StaggeredGrid.count(
                crossAxisCount: 2,
                mainAxisSpacing: 4,
                crossAxisSpacing: 4,
                children: List.generate(toolsGrid.length, (index) {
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
                          padding: EdgeInsets.fromLTRB(8.w, 10.h, 8.w, 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "🔧 معدات الصيانة",
                                style: TextStyles.font18Medium(
                                  context,
                                ).copyWith(color: AppColors.primaryDark),
                              ),
                              SizedBox(height: 4.h),
                              Divider(),
                              SizedBox(height: 8.h),
                              ...toolsGrid[index].map((item) => Padding(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 4),
                                    child: Row(
                                      children: [
                                        Icon(Icons.check_circle_outline,
                                            color: AppColors.primaryColor,
                                            size: 16.sp),
                                        SizedBox(width: 6.w),
                                        Expanded(
                                          child: Text(
                                            item.questionName ?? "",
                                            style: TextStyles.font14Regular(
                                              context,
                                            ).copyWith(
                                                color: AppColors.primaryDark),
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
