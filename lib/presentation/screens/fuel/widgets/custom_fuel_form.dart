import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/core/utils/app_styles.dart';
import 'package:fms/logic/on_road/on_road_cubit.dart';
import 'package:fms/presentation/screens/fuel/widgets/style_card.dart';
import 'package:fms/presentation/screens/on_Road/widgets/cash_payment_method.dart';
import 'package:fms/presentation/screens/on_Road/widgets/gas_stations.dart';

class CustomFuelForm extends StatefulWidget {
  const CustomFuelForm({super.key});

  @override
  State<CustomFuelForm> createState() => _CustomFuelFormState();
}

class _CustomFuelFormState extends State<CustomFuelForm> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const GasStations(),
        SizedBox(height: 8.h),
        StyleCard(
          child: Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: OnRoadCubit.get(context)
                      .numberOfKilometersController,
                  keyboardType: TextInputType.number,
                  decoration: _buildInputDecoration(
                      "عدد الكيلو مترات",
                      Icons.straighten),
                  maxLines: 1,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'الرجاء إدخال عدد الكيلو مترات';
                    }
                    if (double.tryParse(value) == null) {
                      return 'الرجاء إدخال رقم صالح';
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(width: 12.h),
              ElevatedButton.icon(
                onPressed: () async =>
                await OnRoadCubit.get(context)
                    .pickImages(0),
                icon: Icon(Icons.upload_file,
                    color: AppColors.textSecondary),
                label: Text(
                  "رفع صورة العداد",
                  style: TextStyles.font14Medium(
                    context,
                  ).copyWith(
                      color: AppColors.textSecondary),
                ),
                style: _uploadButtonStyle(),
              ),
            ],
          ),
        ),
        StyleCard(
          child: Column(
            children: [
              TextFormField(
                controller: OnRoadCubit.get(context)
                    .doubleFuelQuantityInnLitersController,
                keyboardType: TextInputType.number,
                decoration: _buildInputDecoration(
                    "كمية الوقود باللتر",
                    Icons.local_gas_station),
                maxLines: 1,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'الرجاء إدخال كمية الوقود';
                  }
                  if (double.tryParse(value) == null) {
                    return 'الرجاء إدخال رقم صالح';
                  }
                  return null;
                },
              ),
              SizedBox(height: 12.h),
              TextFormField(
                controller: OnRoadCubit.get(context)
                    .fuelCostController,
                keyboardType: TextInputType.number,
                decoration: _buildInputDecoration(
                    "تكلفة الوقود", Icons.money),
                maxLines: 1,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'الرجاء إدخال تكلفة الوقود';
                  }
                  if (double.tryParse(value) == null) {
                    return 'الرجاء إدخال رقم صالح';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
        // SizedBox(height: 8.h),
        StyleCard(
          child: CashPaymentMethod(),
        ),
        SizedBox(height: 8.h),
        StyleCard(
          child: Column(
            children: [
              TextField(
                controller: OnRoadCubit.get(context)
                    .driverCommentController,
                keyboardType: TextInputType.multiline,
                maxLines: 3,
                decoration: _buildInputDecoration(
                    "ملاحظات السائق", Icons.note_alt),
              ),
              SizedBox(height: 12.h),
              ElevatedButton.icon(
                onPressed: () async {
                  await OnRoadCubit.get(context)
                      .pickImages(1);
                },
                icon: Icon(Icons.upload_file,
                    color: AppColors.textSecondary),
                label: Text(
                  "رفع صورة الفاتورة",
                  style: TextStyles.font18Medium(
                    context,
                  ).copyWith(
                      color: AppColors.textSecondary),
                ),
                style: _uploadButtonStyle(),
              ),
            ],
          ),
        ),
        SizedBox(height: 8.h),
        if (OnRoadCubit.get(context)
            .images
            .isNotEmpty)
          Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Text(
                "الصور المرفوعة:",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Almarai",
                  color: AppColors.mainColor,
                ),
              ),
              SizedBox(height: 10.h),
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics:
                NeverScrollableScrollPhysics(),
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                children: OnRoadCubit.get(context)
                    .images
                    .map((image) => ClipRRect(
                  borderRadius:
                  BorderRadius.circular(
                      8),
                  child: Image.file(
                      File(image.path),
                      fit: BoxFit.cover),
                ))
                    .toList(),
              ),
            ],
          ),
        SizedBox(height: 20.h),
      ],
    );
  }

  InputDecoration _buildInputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyles.font18Medium(
        context,
      ).copyWith(color: AppColors.textSecondary),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: Colors.grey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide(color: AppColors.mainColor, width: 1.5.w),
      ),
      prefixIcon: Icon(icon),
    );
  }

  ButtonStyle _uploadButtonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: Colors.grey.shade100,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: AppColors.mainColor),
      ),
    );
  }
}
