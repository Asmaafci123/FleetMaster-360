import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/presentation/screens/driver_shipments/widgets/shipment_card.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/thems/app_colors.dart';
class MyShipments extends StatelessWidget {
  static const routeName = 'My Shipments';
  const MyShipments({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar:AppBar(
        backgroundColor:Colors.white,
        centerTitle: true,
        title:Text(AppStrings.myShipments.tr(),style: TextStyle(
          fontSize: MediaQuery.of(context).size.width * 0.05,
          fontWeight: FontWeight.bold,
        ),),
        actions: [
          IconButton(
            iconSize: 32.sp,
            padding: EdgeInsets.all(12.sp),
            icon: Icon(Icons.search, color:AppColors.mainColor),
            onPressed: () {
              // فتح الإعدادات
            },
          ),
          IconButton(
            iconSize: 32.sp,
            padding: EdgeInsets.all(12.sp),
            icon: Icon(Icons.notifications_none_sharp, color:AppColors.mainColor),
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
      ) ,
      body: Padding(
        padding:EdgeInsets.symmetric(vertical: 20.h,horizontal: 16.w),
        child: ListView.separated(
          separatorBuilder:(context,index)=>SizedBox(height: 15.h,) ,
          itemBuilder: (context,index)=>Shipment(),
          itemCount: 4,),
      ),
    );
  }
}
