import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class TruckIssues extends StatelessWidget {
  final   List<Map<String, dynamic>> truckIssues;
  const TruckIssues({super.key,required this.truckIssues});

  @override
  Widget build(BuildContext context) {
    return  ListView.builder(
      itemCount: truckIssues.length,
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
                  child: Icon(Icons.warning, color: truckIssues[index]['color'], size: 30),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                          truckIssues[index]['title'],
                          style: TextStyle(
                              fontSize:14.sp,
                              fontWeight: FontWeight.w600,
                              color:Colors.black,
                              fontFamily: "Almarai")
                      ),
                      SizedBox(height: 4.h),
                      Text(
                          "مستوى الخطورة: ${truckIssues[index]['severity']}",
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
