import 'package:easy_localization/easy_localization.dart';
import 'package:easy_stepper/easy_stepper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_strings.dart';
import 'package:fms/presentation/screens/precheck/widgets/precheck_question.dart';
import '../../../core/thems/app_colors.dart';
import '../../widgets/main_button.dart';

class PreCheckScreen extends StatefulWidget {
  static const routeName = 'PreCheckScreen';
  const PreCheckScreen({super.key});

  @override
  State<PreCheckScreen> createState() => _PreCheckScreenState();
}

class _PreCheckScreenState extends State<PreCheckScreen> {
  int activeStep = 0;
  bool isChecked = false;
  final int questionCount = 7;
  List<bool?> answers = List.filled(7, null);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          title: Text(AppStrings.preCheck.tr(),style: TextStyle(
              fontSize:20.sp,
              fontWeight: FontWeight.w800,
              color:AppColors.mainColor,
              fontFamily: "Almarai")),
          actions: [
            IconButton(
              iconSize: 32.sp,
              padding: EdgeInsets.all(12.sp),
              icon: Icon(Icons.notifications_none_sharp,
                  color: AppColors.mainColor),
              onPressed: () {
                // فتح الإعدادات
              },
            ),
          ],
          leading: IconButton(
            iconSize: 28.sp,
            padding: EdgeInsets.all(12.sp),
            icon: Icon(Icons.menu),
            onPressed: () {
              // Open drawer
            },
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 10.h,horizontal: 14.w),
            child: Column(
              children: [
                // ✅ نص توضيحي مع أيقونة تحذيرية
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.warning, // أيقونة تعبيرية عن الفحص
                      color: Colors.orangeAccent,
                      size: 24.sp,
                    ),
                    Expanded(
                      child: Text(
                        "يرجى التأكد من جميع عناصر السلامة قبل بدء الرحلة لضمان القيادة الآمنة.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                          fontFamily: "Almarai",
                          height: 2
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10.h,
                ),
                EasyStepper(
                    activeStep: activeStep,
                    lineStyle: LineStyle(lineLength: 65.w),
                    stepShape: StepShape.circle,
                    stepBorderRadius: 15,
                    borderThickness: 2,
                    stepRadius: 26,
                    finishedStepBorderColor:Colors.green,
                    finishedStepTextColor: Colors.green,
                    finishedStepBackgroundColor:Colors.green,
                    activeStepIconColor: Colors.deepOrange,
                    showLoadingAnimation: false,
                    defaultStepBorderType: BorderType.normal,
                    activeStepBackgroundColor: AppColors.mainColor,
                    unreachedStepBackgroundColor: AppColors.greyColor,
                    steps: [
                      EasyStep(
                        customStep: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: GestureDetector(
                            // onTap: ()
                            // {
                            //   setState(() {
                            //     activeStep=0;
                            //   });
                            // },
                            child: Opacity(
                                opacity: activeStep >= 0 ? 1 : 0.3,
                                child:Icon(Icons.fire_truck_outlined,color: Colors.white,size: 26.sp,)
                            ),
                          ),
                        ),
                        customTitle: Text('فحص  داخلي للشاحنة',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w700,
                                color:AppColors.mainColor,
                                fontFamily: "Almarai")),
                      ),
                      EasyStep(
                        customStep: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: GestureDetector(
                            // onTap: ()
                            // {
                            //   setState(() {
                            //     activeStep=1;
                            //   });
                            // },
                            child: Opacity(
                              opacity: activeStep >= 0 ? 1 : 0.3,
                              child:Icon(Icons.fire_truck_outlined,color: Colors.white,size: 26.sp,)
                            ),
                          ),
                        ),
                        customTitle: Text('فحص  خارجي للشاحنة',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w700,
                                color:AppColors.mainColor,
                                fontFamily: "Almarai")),
                      ),
                      EasyStep(
                        customStep: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: GestureDetector(
                            // onTap: ()
                            // {
                            //   setState(() {
                            //     activeStep=2;
                            //   });
                            // },
                            child: Opacity(
                                opacity: activeStep >= 0 ? 1 : 0.3,
                                child:Icon(Icons.fire_truck_outlined,color: Colors.white,size: 26.sp,)
                            ),
                          ),
                        ),
                        customTitle: Text('ميكانيكا',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w700,
                                color:AppColors.mainColor,
                                fontFamily: "Almarai")),
                      ),

                    ]),
                activeStep==0?
                Flexible(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 0.h),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Icon(Icons.fire_truck_outlined,color:AppColors.redColor,size: 26.sp,),
                            SizedBox(width: 5.w,),
                            Text('تمت الاجابه على  5  من  10',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize:20.sp,
                                    fontWeight: FontWeight.w800,
                                    color:AppColors.redColor,
                                    fontFamily: "Almarai")),
                          ],
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        Row(
                          children: [
                            Spacer(),
                            Text("نعم",
                                style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                    fontFamily: "Almarai")),
                            SizedBox(
                              width: 38.w,
                            ),
                            Text("لا",
                                style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                    fontFamily: "Almarai")),
                            SizedBox(
                              width: 20.w,
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        SizedBox(
                          height:320.h,
                          child:   ListView.builder(
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              return Row(
                                children: [
                                  Expanded(
                                    flex: 7,
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text("${index + 1} .",
                                            style: TextStyle(
                                                fontSize: 18.sp,
                                                fontWeight: FontWeight.w800,
                                                color: Colors.black,
                                                fontFamily: "Almarai")),
                                        Expanded(
                                          flex: 7,
                                          child: Text(
                                            "سماعات حساسات جانبية",
                                            style: TextStyle(
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.black,
                                                fontFamily: "Almarai"),
                                            maxLines: 3,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Spacer(),
                                  Checkbox(
                                    checkColor: Colors.green, // لون علامة الصح
                                    fillColor: MaterialStateProperty.resolveWith<Color>(
                                          (states) {
                                        return Colors.white; // اللون الداخلي دائماً أبيض
                                      },
                                    ),
                                    side: MaterialStateBorderSide.resolveWith(
                                          (states) {
                                        if (answers[index] == true) {
                                          return BorderSide(color: Colors.green, width: 2.0); // تغيير لون الحدود عند التحديد
                                        }
                                        return BorderSide(color: Colors.grey, width: 1.0); // لون الحدود الافتراضي
                                      },
                                    ),
                                    value: answers[index] == true,
                                    onChanged: (value) {
                                      setState(() {
                                        answers[index] = true; // تسجيل الإجابة "نعم"
                                      });
                                    },
                                  ),
                                  SizedBox(width: 10.w),

                                  Checkbox(
                                    checkColor:AppColors.redColor, // لون علامة الصح
                                    fillColor: MaterialStateProperty.resolveWith<Color>(
                                          (states) {
                                        return Colors.white; // اللون الداخلي دائماً أبيض
                                      },
                                    ),
                                    side: MaterialStateBorderSide.resolveWith(
                                          (states) {
                                        if (answers[index] == false) {
                                          return BorderSide(color:AppColors.redColor, width: 2.0); // تغيير لون الحدود عند التحديد
                                        }
                                        return BorderSide(color: Colors.grey, width: 1.0); // لون الحدود الافتراضي
                                      },
                                    ),
                                    value: answers[index] == false,
                                    onChanged: (value) {
                                      setState(() {
                                        answers[index] = false; // تسجيل الإجابة "لا"
                                      });
                                    },
                                  ),
                                ],
                              );
                            },
                            itemCount: 7,),
                        ),
                        MainButton(
                            onPressed: () {
                              setState(() {
                                activeStep=1;
                              });
                            },
                            title: "next".tr()),
                      ],
                    ),
                  ),
                ):
                activeStep==1?
                Flexible(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 0.h),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Spacer(),
                            Text("نعم",
                                style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                    fontFamily: "Almarai")),
                            SizedBox(
                              width: 38.w,
                            ),
                            Text("لا",
                                style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                    fontFamily: "Almarai")),
                            SizedBox(
                              width: 20.w,
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        SizedBox(
                          height:320.h,
                          child:   ListView.builder(
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              return Row(
                                children: [
                                  Expanded(
                                    flex: 7,
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text("${index + 1} .",
                                            style: TextStyle(
                                                fontSize: 18.sp,
                                                fontWeight: FontWeight.w800,
                                                color: Colors.black,
                                                fontFamily: "Almarai")),
                                        Expanded(
                                          flex: 7,
                                          child: Text(
                                            "سماعات حساسات جانبية",
                                            style: TextStyle(
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.black,
                                                fontFamily: "Almarai"),
                                            maxLines: 3,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Spacer(),
                                  Checkbox(
                                    checkColor: Colors.green, // لون علامة الصح
                                    fillColor: MaterialStateProperty.resolveWith<Color>(
                                          (states) {
                                        return Colors.white; // اللون الداخلي دائماً أبيض
                                      },
                                    ),
                                    side: MaterialStateBorderSide.resolveWith(
                                          (states) {
                                        if (answers[index] == true) {
                                          return BorderSide(color: Colors.green, width: 2.0); // تغيير لون الحدود عند التحديد
                                        }
                                        return BorderSide(color: Colors.grey, width: 1.0); // لون الحدود الافتراضي
                                      },
                                    ),
                                    value: answers[index] == true,
                                    onChanged: (value) {
                                      setState(() {
                                        answers[index] = true; // تسجيل الإجابة "نعم"
                                      });
                                    },
                                  ),
                                  SizedBox(width: 10.w),

                                  Checkbox(
                                    checkColor:AppColors.redColor, // لون علامة الصح
                                    fillColor: MaterialStateProperty.resolveWith<Color>(
                                          (states) {
                                        return Colors.white; // اللون الداخلي دائماً أبيض
                                      },
                                    ),
                                    side: MaterialStateBorderSide.resolveWith(
                                          (states) {
                                        if (answers[index] == false) {
                                          return BorderSide(color:AppColors.redColor, width: 2.0); // تغيير لون الحدود عند التحديد
                                        }
                                        return BorderSide(color: Colors.grey, width: 1.0); // لون الحدود الافتراضي
                                      },
                                    ),
                                    value: answers[index] == false,
                                    onChanged: (value) {
                                      setState(() {
                                        answers[index] = false; // تسجيل الإجابة "لا"
                                      });
                                    },
                                  ),
                                ],
                              );
                            },
                            itemCount: 7,),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: MainButton(
                                  onPressed: () {
                                    setState(() {
                                      activeStep=0;
                                    });
                                  },
                                  title: "السابق"),
                            ),
                           Spacer(),
                           Expanded(child:  MainButton(
                               onPressed: () {
                                 setState(() {
                                   activeStep=2;
                                 });
                               },
                               title: "next".tr()),)
                          ],
                        )
                      ],
                    ),
                  ),
                ):
                Flexible(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 0.h),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Spacer(),
                            Text("نعم",
                                style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                    fontFamily: "Almarai")),
                            SizedBox(
                              width: 38.w,
                            ),
                            Text("لا",
                                style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                    fontFamily: "Almarai")),
                            SizedBox(
                              width: 20.w,
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        SizedBox(
                          height:320.h,
                          child:   ListView.builder(
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              return Row(
                                children: [
                                  Expanded(
                                    flex: 7,
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text("${index + 1} .",
                                            style: TextStyle(
                                                fontSize: 18.sp,
                                                fontWeight: FontWeight.w800,
                                                color: Colors.black,
                                                fontFamily: "Almarai")),
                                        Expanded(
                                          flex: 7,
                                          child: Text(
                                            "سماعات حساسات جانبية",
                                            style: TextStyle(
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.black,
                                                fontFamily: "Almarai"),
                                            maxLines: 3,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Spacer(),
                                  Checkbox(
                                    checkColor: Colors.green, // لون علامة الصح
                                    fillColor: MaterialStateProperty.resolveWith<Color>(
                                          (states) {
                                        return Colors.white; // اللون الداخلي دائماً أبيض
                                      },
                                    ),
                                    side: MaterialStateBorderSide.resolveWith(
                                          (states) {
                                        if (answers[index] == true) {
                                          return BorderSide(color: Colors.green, width: 2.0); // تغيير لون الحدود عند التحديد
                                        }
                                        return BorderSide(color: Colors.grey, width: 1.0); // لون الحدود الافتراضي
                                      },
                                    ),
                                    value: answers[index] == true,
                                    onChanged: (value) {
                                      setState(() {
                                        answers[index] = true; // تسجيل الإجابة "نعم"
                                      });
                                    },
                                  ),
                                  SizedBox(width: 10.w),

                                  Checkbox(
                                    checkColor:AppColors.redColor, // لون علامة الصح
                                    fillColor: MaterialStateProperty.resolveWith<Color>(
                                          (states) {
                                        return Colors.white; // اللون الداخلي دائماً أبيض
                                      },
                                    ),
                                    side: MaterialStateBorderSide.resolveWith(
                                          (states) {
                                        if (answers[index] == false) {
                                          return BorderSide(color:AppColors.redColor, width: 2.0); // تغيير لون الحدود عند التحديد
                                        }
                                        return BorderSide(color: Colors.grey, width: 1.0); // لون الحدود الافتراضي
                                      },
                                    ),
                                    value: answers[index] == false,
                                    onChanged: (value) {
                                      setState(() {
                                        answers[index] = false; // تسجيل الإجابة "لا"
                                      });
                                    },
                                  ),
                                ],
                              );
                            },
                            itemCount: 7,),
                        ),
                        MainButton(
                            onPressed: () {
                              setState(() {
                                activeStep=1;
                              });
                            },
                            title: "السابق"),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ));
  }
}
