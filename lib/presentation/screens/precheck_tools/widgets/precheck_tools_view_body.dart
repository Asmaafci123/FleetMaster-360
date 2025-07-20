import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/logic/home/home_cubit.dart';
import 'package:fms/logic/home/home_states.dart';
import 'package:shimmer/shimmer.dart';
import 'custom_precheck_tools.dart';

class PreCheckToolsViewBody extends StatefulWidget {
  const PreCheckToolsViewBody({super.key});

  @override
  State<PreCheckToolsViewBody> createState() => _PreCheckToolsViewBodyState();
}

class _PreCheckToolsViewBodyState extends State<PreCheckToolsViewBody> {
  bind() async {
    await context
        .read<HomeCubit>()
        .getTools(int.parse(AppConstants.currentSubTrip?.tripId ?? ""));
  }

  @override
  void initState() {
    super.initState();
    bind();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeStates>(builder: (context, state) {
      if (state is GetToolsLoading) {
        return Center(
          child: SizedBox(
            child: Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: AppColors.primaryBlue.withOpacity(0.5),
              child: Container(
                height: 300.h,
                margin: EdgeInsets.symmetric(horizontal: 16.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.r),
                  color: Colors.white,
                ),
              ),
            ),
          ),
        );
      }
      if (state is GetToolsSuccess || state is ChaneNextWidgetSuccess) {
        return const CustomPreCheckTools();
      }
      if (state is GetToolsFail) {
        log(state.message ?? "errror");
        return SizedBox(
          height: 200.h,
          child: Center(
            child: Text('حدث خطأ أثناء تحميل البيانات',
                style: TextStyles.font20Regular(
                  context,
                )),
          ),
        );
      }
      return Center(
        child: Text('لا توجد بيانات لعرضها',
            style: TextStyles.font20Regular(
              context,
            )),
      );
    });
  }
}
