import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import '../../../../data/models/question_model/question_model.dart';

class FirstAidKit extends StatelessWidget {
  final List<QuestionModel> firstAidKit;
  const FirstAidKit({super.key, required this.firstAidKit});

  @override
  Widget build(BuildContext context) {
    int mid = (firstAidKit.length / 2).ceil();

    List<List<QuestionModel>> firstAidKitGrid = [
      firstAidKit.sublist(0, mid),
      firstAidKit.sublist(mid),
    ];
    return firstAidKitGrid.isEmpty
        ? Center(
            child: Text("لا توجد شنطة الإسعافات الأولية حالياً",
                style: TextStyles.font20Regular(
                  context,
                ).copyWith(color: AppColors.primaryDark)))
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "يرجى التأكد من محتويات شنطة الإسعافات الأولية قبل التحرك لضمان السلامة. 🚛🩹",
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
                          padding: EdgeInsets.fromLTRB(8.w, 10.h, 8.w, 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "🩹 شنطة الاسعافات",
                                style: TextStyles.font18Medium(
                                  context,
                                ).copyWith(color: AppColors.primaryDark),
                              ),
                              SizedBox(height: 4.h),
                              Divider(),
                              SizedBox(height: 8.h),
                              ...firstAidKitGrid[index].map((item) => Padding(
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
