import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/thems/app_colors.dart';
class FuelStationForm extends StatefulWidget {
  const FuelStationForm({super.key});

  @override
  State<FuelStationForm> createState() => _FuelStationFormState();
}

class _FuelStationFormState extends State<FuelStationForm> {
  final TextEditingController _stationNameController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  List<File> _images = [];
  String? _selectedStation;
  final List<String> _stations = ["محطة 1", "محطة 2", "محطة 3", "محطة 4"];
  final List<Map<String, dynamic>> paymentMethods = [
    {"name": "بطاقة بنكية", "icon": Icons.credit_card},
    {"name": "نقدًا", "icon": Icons.attach_money},
  ];
  String? selectedPaymentMethod;


  Future<void> _pickImages() async {
    final pickedFiles = await ImagePicker().pickMultiImage();
    setState(() {
      _images = pickedFiles.map((file) => File(file.path)).toList();
    });
    }

  void _submitForm() {
    print("اسم المحطة: ${_stationNameController.text}");
    print("الملاحظات: ${_notesController.text}");
    print("عدد الصور: ${_images.length}");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("تم إرسال البيانات بنجاح!")),
    );
  }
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
            DropdownButtonFormField<String>(
              value: _selectedStation,
              decoration: InputDecoration(
                labelText: "اسم محطة البنزين",
                labelStyle: TextStyle(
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
                prefixIcon: Icon(Icons.local_gas_station),
              ),
              items: _stations.map((station) => DropdownMenuItem(
                value: station,
                child: Text(station),
              )).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedStation = value;
                });
              },
            ),
            SizedBox(height: 10.h),
            Row(
              children: [
                Flexible(
                  child: TextField(
                    controller: _notesController,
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
                      onPressed: _pickImages,
                    //  icon: Icon(Icons.upload_file, size: 24,    color: AppColors.mainColor,),
                      label: SizedBox(
                        width: 60,
                        child: Column(
                          children: [
                            Icon(Icons.upload_file, size: 24,    color: AppColors.mainColor,),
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
                        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        textStyle: TextStyle(fontSize: 18),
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
              controller: _notesController,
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
              controller: _notesController,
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
            DropdownButtonFormField<String>(
              value: selectedPaymentMethod,
              decoration: InputDecoration(
                labelText: "طريقة الدفع",
                labelStyle: TextStyle(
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
                prefixIcon: Icon(Icons.payment, color: AppColors.greyColor),
              ),
              items: paymentMethods.map((method) => DropdownMenuItem(
                value: method["name"]as String,
                child: Row(
                  children: [
                    Icon(method["icon"] as IconData, color: AppColors.greyColor),
                    SizedBox(
                      width: 10.w,
                    ),
                    Text(method["name"],style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        color: AppColors.greyColor,
                        fontFamily: "Almarai"),),
                  ],
                ),
              )).toList(),
              onChanged: (value) {
                setState(() {
                  selectedPaymentMethod = value;
                });
              },
            ),
            SizedBox(height: 10.h),
            TextField(
              controller: _notesController,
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
              onPressed: _pickImages,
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
              children: _images.map((image) => Image.file(image)).toList(),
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
          onPressed: _submitForm,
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
