import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/presentation/screens/take5/widgets/headline.dart';

import '../../../core/thems/app_colors.dart';
import '../../widgets/main_button.dart';

class Take5Step1Screen extends StatefulWidget {
  static const routeName = 'Take5Step1Screen';
  const Take5Step1Screen({super.key});

  @override
  State<Take5Step1Screen> createState() => _Take5Step1ScreenState();
}

class _Take5Step1ScreenState extends State<Take5Step1Screen> {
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
        title: Text("الفحص الأولي للموقع",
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
      body: SingleChildScrollView(
          physics: ScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 15.w),
            child: Column(
              children: [
                Text(
                  '📌 خطوات هامة قبل فحص الموقع:',
                  style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w800,
                      color: Colors.black,
                      fontFamily: "Almarai"),
                ),
                SizedBox(height: 10.h),
                Headline(
                  icon: "👁️",
                  title: "stop and look around jopSite".tr(),
                ),
                SizedBox(
                  height: 5.h,
                ),
                Headline(
                  icon: "🤔",
                  title: "think at your work".tr(),
                ),
                SizedBox(height: 10.h),
                Divider(
                  indent: 100.w,
                  endIndent: 100.w,
                  color: AppColors.greyColor,
                  thickness: 0.5,
                ),
                SizedBox(height: 10.h),
                FormBuilder(
                  //     key: _formKey,
                  autovalidateMode: AutovalidateMode.disabled,
                  child: Column(
                    children: [
                      Headline(
                        icon: "✅",
                        title: "answer these questions".tr(),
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
                      SizedBox(
                        height: 30.h,
                      ),
                      MainButton(
                          onPressed: () {
                            // if (_formKey.currentState?.validate() ==
                            //     true) {
                            //   cubit.toggleToDangers();
                            // }
                            showDialog(
                              context: context,
                              barrierDismissible: true,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: Center(
                                    child: Text('تأكيد الفحص',style: TextStyle(
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.mainColor,
                                        fontFamily: "Almarai")),
                                  ),
                                  content:Container(
                                    width:250.w,
                                    constraints: BoxConstraints(
                                      maxHeight: MediaQuery.of(context).size.height * 0.6, // تحديد أقصى ارتفاع
                                    ),
                                    child: ListView.separated(
                                        shrinkWrap: true,
                                        itemBuilder: (context,index)
                                        {
                                          return Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text("${index + 1} .",
                                                      style: TextStyle(
                                                          fontSize: 18.sp,
                                                          fontWeight: FontWeight.w800,
                                                          color: Colors.black,
                                                          fontFamily: "Almarai")),
                                                  Expanded(
                                                    child: Text(
                                                        'هل قمت بفحص المكان وتأكدت من السلامة؟',style: TextStyle(
                                                        fontSize: 16.sp,
                                                        fontWeight: FontWeight.w400,
                                                        color: Colors.black,
                                                        fontFamily: "Almarai")),
                                                  ),
                                                ],
                                              ),
                                              Text(
                                                  'الإجابة: ${isChecked ? 'نعم' : 'لا'}',style: TextStyle(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w400,
                                                  color: AppColors.redColor,
                                                  fontFamily: "Almarai")),
                                            ],
                                          );
                                        }, separatorBuilder: (context,index)=>SizedBox(height: 5,), itemCount: 7),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context)
                                            .pop(); // إغلاق الـ dialog
                                      },
                                      child: Text('إلغاء',style: TextStyle(
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.redColor,
                                          fontFamily: "Almarai")),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        setState(() {
                                          // تحديث الإجابة بناءً على التأكيد
                                          // isCheckedList[index] = !isCheckedList[index];
                                        });
                                        Navigator.of(context)
                                            .pop(); // إغلاق الـ dialog
                                      },
                                      child: Text('تأكيد',style: TextStyle(
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.mainColor,
                                          fontFamily: "Almarai")),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          title: "next".tr()),
                      SizedBox(
                        height: 30.h,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )),
    );
  }
}
