import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/presentation/screens/selected_sub_trip/widgets/sub_trip_info.dart';

import '../../../../core/thems/app_colors.dart';
import '../../../../data/models/location_model/location_model.dart';
class LocationWidget extends StatelessWidget {
  final LocationModel location;
  const LocationWidget({super.key,required this.location});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
      child: Card(
        color: Colors.white,
        elevation: 8,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('تفاصيل الوجهة',
                  style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.mainColor,
                      fontFamily: "Almarai")),
              Divider(),
              Text('بيانات العميل',
                  style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.mainColor,
                      fontFamily: "Almarai")),
              SizedBox(height: 5.h),
              SubTripInfoWidget(icon:Icons.person,title: 'الاسم', value:location.customerName??""),
              SubTripInfoWidget(icon:Icons.phone, title:'رقم موبايل',value: location.customerPhoneNumber??""),
              Divider(),

              Text('بيانات المستلم',
                  style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.mainColor,
                      fontFamily: "Almarai")),
              SizedBox(height: 5.h),
              SubTripInfoWidget(icon:Icons.person,title: 'الاسم',value: location.recipientName??""),
              SubTripInfoWidget(icon:Icons.phone,title: 'رقم موبايل',value: location.recipientPhoneNumber??""),

              Divider(),

              /// بيانات إضافية عن الشحنة
              SubTripInfoWidget(icon:
                  Icons.location_on, title: 'الوجهة', value:location.address??""),
              SubTripInfoWidget(icon:Icons.line_weight, title: 'الكمية',value: "${location.qty.toString()??""} طن "),
              SubTripInfoWidget(icon: Icons.category,title:  'نوع المنتج',value: location.materialType??""),
            ],
          ),
        ),
      ),
    );
  }
}
