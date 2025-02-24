import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/presentation/screens/take5/widgets/headline.dart';

import '../../../core/thems/app_colors.dart';
import '../../widgets/main_button.dart';

class Take5Step2Screen extends StatefulWidget {
  static const routeName = 'Take5Step2Screen';
  const Take5Step2Screen({super.key});

  @override
  State<Take5Step2Screen> createState() => _Take5Step2ScreenState();
}

class _Take5Step2ScreenState extends State<Take5Step2Screen> {
  bool isChecked = false;
  final int questionCount = 7;
  List<bool?> answers = List.filled(7, null); // قائمة لحفظ إجابات الأسئلة (نعم أو لا)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          title: Text("استعدادات ما بعد العمل",
              style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.mainColor,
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
        body: Padding(
            padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),
            child: FormBuilder(
              //     key: _formKey,
              autovalidateMode: AutovalidateMode.disabled,
              child: Column(children: [
                Headline(
                  icon: "✅",
                  title: "answer these questions".tr(),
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
                ListView.separated(
                    shrinkWrap: true,
                    separatorBuilder:  (context, index)=>SizedBox(height: 12.h,),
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
                                    "هل يمكنك أداء العمل المكلف به بطريقة آمنة؟",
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
                            fillColor: MaterialStateProperty.resolveWith<Color>(
                                  (states) {
                                if (answers[index] == true) {
                                  return Colors.green; // لون عند التحديد (نعم)
                                }
                                return Colors.white;// لون افتراضي عند عدم التحديد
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
                            fillColor: MaterialStateProperty.resolveWith<Color>(
                                  (states) {
                                if (answers[index] == false) {
                                  return Colors.red; // لون عند التحديد (لا)
                                }
                                return Colors.white; // لون افتراضي عند عدم التحديد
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
                Spacer(),
                MainButton(
                    title: "التالي",
                    onPressed: () {
                      // if (_formKey.currentState?.validate() ==
                      //     true) {
                      //   cubit.toggleToDangers();
                      // }
                      if (answers.contains(null)) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("يجب الإجابة على جميع الأسئلة قبل المتابعة."),
                            backgroundColor: Colors.red,
                          ),
                        );
                      } else {
                        // تابع إلى الصفحة التالية
                      }
                    })
              ]),
            )));
  }
}
