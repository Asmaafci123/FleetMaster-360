import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../data/models/precheck_question_model/preCheck_question_model.dart';
import 'first_aid_kit_item.dart';

class FirstAidKit extends StatelessWidget {
  final List<PreCheckQuestionModel> firstAidKit;
  const FirstAidKit({super.key,required this.firstAidKit});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "يرجى التأكد من محتويات شنطة الإسعافات الأولية قبل التحرك لضمان السلامة. 🚛🩹",
          style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16.sp,
              fontFamily: "Almarai",
              //  height: .5.h,
              color: Colors.black),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 10.h),
        TweenAnimationBuilder(
          duration: Duration(milliseconds: 1000),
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
              padding: EdgeInsets.fromLTRB(8.w, 10.h, 8.w, 10.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text("🩹 شنطة الاسعافات",
                      style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w800,
                          color: Colors.black,
                          fontFamily: "Almarai")),
                  SizedBox(height: 4.h),
                  Divider(),
                  SizedBox(height: 8.h),
                  Column(
                    children: List.generate(
                        firstAidKit.length,
                        (index) => Padding(
                              padding: EdgeInsets.symmetric(vertical: 4.h),
                              child: FirstAidKitItem(item: firstAidKit[index],)
                            )),
                  ),
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
}
