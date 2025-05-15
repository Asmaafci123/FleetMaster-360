import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/thems/app_colors.dart';
import '../../../widgets/custom_text_field.dart';

class CommentDialog extends StatelessWidget {
  final TextEditingController commentController;
  final Future<void> Function() senLoadingDriverCommentToRoad;
  const CommentDialog ({super.key,required this.commentController,required this.senLoadingDriverCommentToRoad});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        "ملاحظاتك لسواق الطريق",
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.bold,
          fontFamily: "Almarai",
          color: AppColors.mainColor,
        ),
      ),
      content: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context)
                .size
                .height *
                0.5,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              MyTextFormField(
                controller:commentController,
                label: "اكتب ملاحظاتك هنا",
                prefixIcon: Icons
                    .person_outline_sharp,
                validator: (String? value) {
                  if (value!.isEmpty) {
                    return AppStrings.required
                        .tr();
                  }
                  return null;
                },
                keyboardType:
                TextInputType.text,
                maxLines: 3,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () async {
            await senLoadingDriverCommentToRoad();
            Navigator.of(context).pop();
          },
          child: Text(
            "موافق",
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              fontFamily: "Almarai",
              color: AppColors.mainColor,
            ),
          ),
        ),
      ],
    );
  }
}
