import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';

import '../../../../data/models/truck_faults_model/truck_faults_model.dart';
class TruckIssues extends StatelessWidget {
  final  List<TruckFaultsModel>truckFaults;
  const TruckIssues({super.key,required this.truckFaults});

  @override
  Widget build(BuildContext context) {
    return  ListView.builder(
      itemCount: truckFaults.length,
      itemBuilder: (context, index) {
        return Card(
          elevation: 4,
          child: Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 4,
                  offset: Offset(2, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.warning, color:truckFaults[index].severityLevel==1?AppColors.redColor:Colors.orange, size: 30),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                          truckFaults[index].shortDescription??"",
                          style: TextStyle(
                              fontSize:14.sp,
                              fontWeight: FontWeight.w600,
                              color:Colors.black,
                              fontFamily: "Almarai")
                      ),
                      SizedBox(height: 4.h),
                      Text(
                          truckFaults[index].longDescription??"",
                          style: TextStyle(
                              fontSize:12.sp,
                              fontWeight: FontWeight.w400,
                              color:Colors.black,
                              fontFamily: "Almarai")
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
