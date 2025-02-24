import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/thems/app_colors.dart';

class PreCheckQuestionWidget extends StatelessWidget {
  final String questionName;
  final int index;
  const PreCheckQuestionWidget({super.key,required this.questionName, required this.index});
  @override
  Widget build(BuildContext context) {
    return  Padding(
          padding: EdgeInsets.fromLTRB(20.w,0.h, 20.w,0.h),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundColor: AppColors.mainColor,
                    radius: 12.r,
                    child: Center(
                      child: Text(
                        index.toString(),
                        style:  TextStyle(
                          color: Colors.white,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          fontFamily: "Almarai",
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Flexible(
                    child: Text(
                      questionName,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15.sp,
                        fontFamily: "Almarai",
                       height: 1.5, // زيادة المسافة بين الأسطر
                      ),
                      softWrap: true, // السماح بالنص المتعدد الأسطر
                      maxLines: null, // السماح بعدد غير محدود من الأسطر
                      overflow: TextOverflow.visible, // منع الإخفاء التلقائي للنص
                    ),
                  ),
                ],
              ),
              FormBuilderRadioGroup(
                name: index.toString(),
                activeColor: AppColors.mainColor,
                wrapSpacing:50.w,
                decoration:
                InputDecoration(
                    border:const UnderlineInputBorder(
                        borderSide:BorderSide.none
                    ),
                 //   contentPadding: context.locale==const Locale('ar')?EdgeInsets.fromLTRB(0, 0,20.w,0):EdgeInsets.fromLTRB(20.w, 0,0,0)
                ),
                onChanged: (value){
                },
                autovalidateMode: AutovalidateMode.onUserInteraction,
                //validator:FormBuilderValidators.required(errorText: "لم يتم الاجابه على هذا السؤال "),
                // orientation: OptionsOrientation.vertical,
                validator: (value)
                {
                  if(value==null)
                  {
                    return "لم يتم الاجابه على هذا السؤال ";
                  }
                  return null;
                },
                options: [true,false]
                    .map((ans) => FormBuilderFieldOption(
                  value: ans,
                  child: Text(
                      ans?"نعم":"لا",style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 18.sp,
                    fontFamily: "Almarai",)),
                ))
                    .toList(growable: false),//  const [] is more efficient than List.empty(growable: false)
              ),
            ],
      ),
    )
    ;
  }
}
