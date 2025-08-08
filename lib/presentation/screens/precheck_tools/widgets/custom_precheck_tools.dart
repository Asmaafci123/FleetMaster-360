import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/logic/home/home_cubit.dart';
import 'package:fms/presentation/widgets/main_button.dart';
import 'firstAidKit.dart';
import 'mantenance_tools.dart';

class CustomPreCheckTools extends StatefulWidget {
  const CustomPreCheckTools({super.key});

  @override
  State<CustomPreCheckTools> createState() => _CustomPreCheckToolsState();
}

class _CustomPreCheckToolsState extends State<CustomPreCheckTools> {
  @override
  Widget build(BuildContext context) {
    var _cubit=HomeCubit.get(context);
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          children: [
            _cubit.nextWidget == 0
                ? MaintenanceTools(
              tools: _cubit.tools,
            )
                : FirstAidKit(
              firstAidKit: _cubit.firstAidKit,
            ),
            SizedBox(height: 20.h),
            MainButton(title:"التالى",onPressed:() {
              if (_cubit.nextWidget == 0) {
                _cubit.chaneNextWidget();
              } else {
                _cubit.postToolsResult();
              }
            },),
          ],
        ),
      ),
    );
  }
}
