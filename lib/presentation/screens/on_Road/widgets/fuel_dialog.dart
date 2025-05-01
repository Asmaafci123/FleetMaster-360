
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/logic/on_road/on_road_cubit.dart';
import '../../../../core/thems/app_colors.dart';
import 'cash_payment_method.dart';
import 'gas_stations.dart';
class FuelStationForm extends StatefulWidget {
  const FuelStationForm({super.key});

  @override
  State<FuelStationForm> createState() => _FuelStationFormState();
}

class _FuelStationFormState extends State<FuelStationForm> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 10.h),
            child: Text("إدخال بيانات محطة البنزين",
                style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.mainColor,
                    fontFamily: "Almarai")),
          )),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 10.h),
            GasStations(),
            SizedBox(height: 10.h),
            Row(
              children: [
                Flexible(
                  child: TextField(
                    controller: OnRoadCubit.get(context).numberOfKilometersController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "عدد الكيلو مترات",
                      labelStyle:TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.mainColor,
                          fontFamily: "Almarai"),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide(color: Colors.grey),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide(color: AppColors.mainColor, width: 1.5.w),
                      ),
                      prefixIcon: Icon(Icons.note),
                    ),
                    maxLines: 1,
                  ),
                ),
                SizedBox(width: 5.w,),
                SizedBox(
                  width: 60,
                  child: FittedBox(
                    child: ElevatedButton.icon(
                      onPressed:()async
                      {
                        await OnRoadCubit.get(context).pickImages(0);
                      },
                      label: SizedBox(
                        width: 60,
                        child: Column(
                          children: [
                            Icon(Icons.upload_file, size: 24.sp,    color: AppColors.mainColor,),
                            SizedBox(height: 5.h),
                            Text("رفع الصور", style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                                color: AppColors.mainColor,
                                fontFamily: "Almarai")),
                          ],
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                        textStyle: TextStyle(fontSize: 18.sp),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            TextField(
              controller: OnRoadCubit.get(context).doubleFuelQuantityInnLitersController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "كمية الوقود بالتر",
                labelStyle:TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.mainColor,
                    fontFamily: "Almarai"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide(color: AppColors.mainColor, width: 1.5.w),
                ),
                prefixIcon: Icon(Icons.note),
              ),
              maxLines: 1,
            ),
            SizedBox(height: 10.h),
            TextField(
              controller: OnRoadCubit.get(context).fuelCostController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "تكلفة الوقود",
                labelStyle:TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.mainColor,
                    fontFamily: "Almarai"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide(color: AppColors.mainColor, width: 1.5.w),
                ),
                prefixIcon: Icon(Icons.money),
              ),
              maxLines: 1,
            ),
            SizedBox(height: 10.h),
            CashPaymentMethod(),
            SizedBox(height: 10.h),
            TextField(
              controller:OnRoadCubit.get(context).driverCommentController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "ملاحظات السائق",
                labelStyle:TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.mainColor,
                    fontFamily: "Almarai"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide(color: AppColors.mainColor, width: 1.5.w),
                ),
                prefixIcon: Icon(Icons.note_alt),
              ),
              maxLines: 3,
            ),
            SizedBox(height: 10.h),
            ElevatedButton.icon(
              onPressed: ()async
              {
                await OnRoadCubit.get(context).pickImages(1);
              },
              icon: Icon(Icons.upload_file, size: 24,    color: AppColors.mainColor,),
              label: Text("رفع الصور", style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.mainColor,
                  fontFamily: "Almarai")),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                textStyle: TextStyle(fontSize: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            SizedBox(height: 10.h),
            Wrap(
              spacing: 10,
              children:OnRoadCubit.get(context).images.map((image) => Image.file(image)).toList(),
            ),
            SizedBox(height: 10.h),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text("إلغاء",style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.mainColor,
              fontFamily: "Almarai"),),
        ),
        ElevatedButton(
          onPressed: ()async
          {
            await OnRoadCubit.get(context).sendFuelData();
          },
          child: Text("إرسال البيانات",style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.mainColor,
              fontFamily: "Almarai")),
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 14.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            backgroundColor:Colors.white,
            foregroundColor: Colors.white,
            textStyle:  TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.mainColor,
              fontFamily: "Almarai")
          ),
        ),
      ],
    );
  }
}
