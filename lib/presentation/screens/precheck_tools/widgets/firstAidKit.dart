import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class FirstAidKit extends StatefulWidget {

  const FirstAidKit({super.key});

  @override
  State<FirstAidKit> createState() => _FirstAidKitState();
}

class _FirstAidKitState extends State<FirstAidKit> {
  List<String>cat1=["قطن طبي","رباط ضاغط","غطاء عيون ","قطن طبي","رباط ضاغط","غطاء عيون ","قطن طبي","رباط ضاغط","غطاء عيون ","قطن طبي","رباط ضاغط","غطاء عيون "];

  List<String>cat2=["قطن طبي","رباط ضاغط","غطاء عيون ","قطن طبي","رباط ضاغط","غطاء عيون "];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "يرجى التأكد من محتويات شنطة الإسعافات الأولية قبل التحرك لضمان السلامة. 🚛🩹" ,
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
              padding:  EdgeInsets.fromLTRB(8.w,10.h, 8.w, 10.h),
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
                    children: List.generate(cat1.length,
                            (index)=>Padding(
                          padding:
                          const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              Icon(Icons.check_circle_outline,
                                  color: Colors.green, size: 16.sp),
                              SizedBox(width: 6.w),
                              Expanded(
                                child: Text(
                                  cat1[index],
                                  style: TextStyle(
                                      fontSize: 14.sp,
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
