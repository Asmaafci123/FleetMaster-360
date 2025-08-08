import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';

class CustomEndOperation extends StatelessWidget {
  final TextEditingController confirmQuantity;
  final String? amountErrorText;
  final void Function()? onPressedYes;
  final void Function(String)? onChanged;
  const CustomEndOperation(
      {super.key,
      required this.confirmQuantity,
      required this.amountErrorText,
      required this.onPressedYes,
      required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      icon: Icon(
        Icons.check_circle_outline,
        color: Colors.white,
        size: 25.sp,
      ),
      onPressed: () {
        showDialog(
          context: context,
          builder: (context) {
            String? localErrorText;
            return StatefulBuilder(
              builder: (context, setState) {
                return AlertDialog(
                  backgroundColor: Colors.white,
                  title: Center(
                    child: Text("تأكيد",
                        style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.mainColor,
                            fontFamily: "Almarai")),
                  ),
                  content: AppConstants.currentSubTrip?.tripType != 3
                      ? SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TextField(
                                controller: confirmQuantity,
                                keyboardType: TextInputType.number,
                                onChanged: (val) {
                                  onChanged?.call(val);
                                  setState(() {
                                    localErrorText = null;
                                  });
                                },
                                decoration: InputDecoration(
                                  labelText: 'أدخل كمية المادة',
                                  hintText:
                                      'مثال: ${AppConstants.take5dataModel?.locationQtyData?.remainingQty ?? 0} طن',
                                  errorText: localErrorText,
                                  suffix: Padding(
                                    padding: EdgeInsets.only(right: 8.w),
                                    child: Text("طن"),
                                  ),
                                  prefixIcon: Icon(Icons.local_shipping),
                                  border: OutlineInputBorder(),
                                ),
                              ),
                              SizedBox(height: 20.h),
                              Text(
                                "هل أنت متأكد من إنهاء عملية التحميل؟",
                                style: TextStyles.font18Medium(context)
                                    .copyWith(color: AppColors.darkGrey),
                              ),
                            ],
                          ),
                        )
                      : Text(
                          "هل أنت متأكد من إنهاء المهمة؟",
                          style: TextStyles.font18Medium(context)
                              .copyWith(color: AppColors.darkGrey),
                        ),
                  actions: [
                    TextButton(
                      child: Text(
                        "إلغاء",
                        style: TextStyles.font18Medium(context)
                            .copyWith(color: AppColors.redColor),
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    TextButton(
                      onPressed: () {
                        final text = confirmQuantity.text.trim();
                        final enteredQty = double.tryParse(text);
                        final maxQty = AppConstants.take5dataModel
                                ?.locationQtyData?.remainingQty ??
                            double.infinity;

                        if (text.isEmpty) {
                          setState(() {
                            localErrorText = "الكمية مطلوبة";
                          });
                          return;
                        }

                        if (enteredQty == null) {
                          setState(() {
                            localErrorText = "يرجى إدخال رقم صالح";
                          });
                          return;
                        }

                        if (enteredQty <= 0) {
                          setState(() {
                            localErrorText = "الكمية يجب أن تكون أكبر من 0";
                          });
                          return;
                        }

                        if (enteredQty > maxQty) {
                          setState(() {
                            localErrorText =
                                "الكمية أكبر من المتاحة (${maxQty.toStringAsFixed(2)} طن)";
                          });
                          return;
                        }

                        // ✅ لو كل شيء سليم، نفّذ الإجراء
                        onPressedYes?.call();
                      },
                      child: Text(
                        "نعم",
                        style: TextStyles.font18Medium(context)
                            .copyWith(color: AppColors.success),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
      label: Text(
        AppConstants.currentSubTrip?.tripType != 3
            ? "انهاء التحميل"
            : "انهاء المهمة",
        style: TextStyles.font20Medium(
          context,
        ).copyWith(color: Colors.white),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
      ),
    );
  }
}
