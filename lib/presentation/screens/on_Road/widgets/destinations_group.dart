import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/data/models/location_model/location_model.dart';
import 'package:fms/presentation/screens/take5/take5_step1.dart';
import 'package:geolocator/geolocator.dart';

class DestinationsGroup extends StatelessWidget {
  final List<LocationModel> locations;
  final bool view;
  const DestinationsGroup({super.key,required this.view,required this.locations});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      child: SizedBox(
        height: 300.h,
        child: ListView.builder(
            itemCount: locations.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: view==false?()async
                {
                  LocationPermission permission = await Geolocator.checkPermission();
                  if (permission == LocationPermission.denied) {
                    permission = await Geolocator.requestPermission();
                    if (permission == LocationPermission.denied) {
                      print("Location permission denied.");
                      return;
                    }
                  }
                  Position? currentLocation=await Geolocator.getCurrentPosition();
                  double distance = Geolocator.distanceBetween(
                    currentLocation.latitude,
                    currentLocation.longitude,
                    locations[index].lat!,
                    locations[index].lng!,
                  );
                  if(distance<1000)
                    {
                      Navigator.of(context).pop();
                      Navigator.of(context).pushReplacement(
                        PageRouteBuilder(
                          transitionDuration: Duration(milliseconds: 500),
                          pageBuilder: (_, __, ___) => Take5Step1Screen(),
                          transitionsBuilder: (_, animation, __, child) {
                            return SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0, 1), // يبدأ من الأسفل
                                end: Offset.zero,
                              ).animate(CurvedAnimation(
                                parent: animation,
                                curve: Curves.easeOut,
                              )),
                              child: child,
                            );
                          },
                        ),
                      );
                    }
                  else
                    {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("أنت بعيد عن الموقع المحدد بمسافة اكتر 10 كيلومتر تقريبًا.",
                                  style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight:
                                      FontWeight.w600,
                                      color: Colors.white,
                                      fontFamily: "Almarai")),
                              backgroundColor:AppColors.redColor,
                            ),
                          );
                    }
                }:null,
                child: Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                  color: Colors.white,
                  elevation: 10,
                  margin: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          locations[index].customerName??"_",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            fontFamily: "Almarai",
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text("📍 ${locations[index].address} ",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: Colors.grey[700],
                              fontWeight: FontWeight.w700,
                              fontFamily: "Almarai",
                            )),
                        SizedBox(height: 8.h),
                        ...((locations[index].customerPhoneNumber?? "").split(",")).map((phone) => Row(
                              children: [
                                Icon(Icons.phone, size: 16, color: Colors.green),
                                SizedBox(width: 6),
                                Text(phone,
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      fontFamily: "Almarai",
                                    )),
                              ],
                            )),
                        Divider(
                          color: AppColors.greyColor,
                          thickness: 0.35,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              flex: 2,
                              child: Text("📦 المادة: ${locations[index].materialType} ",
                                  style: TextStyle(
                                    fontSize: 11.sp,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: "Almarai",
                                  )),
                            ),
                           Expanded(child:  Text("🔢 الكمية: ${locations[index].qty} طن",
                               style: TextStyle(
                                 fontSize: 11.sp,
                                 fontWeight: FontWeight.bold,
                                 fontFamily: "Almarai",
                               )),)
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
      ),
    );
  }
}
