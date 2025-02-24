import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/presentation/screens/precheck_tools/widgets/firstAidKit.dart';
import 'package:fms/presentation/screens/precheck_tools/widgets/mantenance_tools.dart';
import '../../../core/thems/app_colors.dart';

class PreCheckToolsScreen extends StatefulWidget {
  static const routeName = 'PreCheckToolsScreen';
  const PreCheckToolsScreen({super.key});

  @override
  State<PreCheckToolsScreen> createState() => _PreCheckToolsScreenState();
}

class _PreCheckToolsScreenState extends State<PreCheckToolsScreen> {
  final TextEditingController _toolController = TextEditingController();
  String? _selectedCategory;
  List<List<String>> categories = [

    [
      "ضغط الإطارات",
      "مستوى الوقود",
      "مفتاح بلدى مقاس (24-26) جديد",
      "مفتاح بلدى مقاس (10-11) جديد",
      "ضغط الإطارات",
      "مستوى الوقود",
      "مفتاح بلدى مقاس (24-26) جديد",
      "مفتاح بلدى مقاس (10-11) جديد",
      "مفتاح بلدى مقاس (24-26) جديد",
      "مفتاح بلدى مقاس (10-11) جديد",
      "وجود طفايات الحريق ",
      "شنطة العدة",
      "جهاز غسيل العيون"
    ],
    [
      "ضغط الإطارات",
      "مستوى الوقود",
      "مفتاح بلدى مقاس (24-26) جديد",
      "مفتاح بلدى مقاس (10-11) جديد",
      "ضغط الإطارات",
      "مستوى الوقود",
      "مفتاح بلدى مقاس (24-26) جديد",
      "مفتاح بلدى مقاس (10-11) جديد",
      "مفتاح بلدى مقاس (24-26) جديد",
      "مفتاح بلدى مقاس (10-11) جديد",
      "وجود طفايات الحريق ",
      "شنطة العدة",
      "جهاز غسيل العيون"
    ],
  ];
  int nextWidget=1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFf9f9f9),
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(nextWidget==0?"أدوات الأمان و العدة":"شنطة الاسعافات",
            style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.mainColor,
                fontFamily: "Almarai")),
        actions: [
          IconButton(
            iconSize: 32.sp,
            padding: EdgeInsets.all(12.sp),
            icon: Icon(Icons.notifications_none_sharp,
                color: AppColors.mainColor),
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
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            children: [
             nextWidget==0? MaintenanceTools(
                categories: categories,
              ):FirstAidKit(),
              SizedBox(height: 20.h),
              ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    nextWidget=1;
                  });
                },
                // icon: Icon(Icons.add, color: Colors.white,size: 20.sp,),
                label: Text("التالى",
                    style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 18.sp,
                        fontFamily: "Almarai",
                        height: .5.h,
                        color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.mainColor,
                  minimumSize: Size(double.infinity, 45.h),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

