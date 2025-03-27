import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/presentation/screens/admin_login/admin_login_screen.dart';
import 'package:fms/presentation/widgets/powered_by.dart';
import '../../../data/data_sources/secure_storage.dart';
import '../truck_login/truck_login_screen.dart';

class SplashScreen extends StatefulWidget {
  static const routeName = 'SplashScreen';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String? admin;
  String? adminId;
  int? langId;


  _goNext() async {
    await _getAdminData();
    if (admin == null) {
      if (!mounted) return;
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => AdminLoginScreen(),
          ));

    } else {
      Navigator.of(context).pushNamedAndRemoveUntil(
          TruckSelectionScreen.routeName, (Route<dynamic> route) => false);
    }
  }


  _getAdminData() async {
    final secureStorage = SecureStorageImpl();
    adminId = await secureStorage.readSecureData('admin id');
    String? accToken = await secureStorage.readSecureData( 'admin accessToken');
    String? refToken = await secureStorage.readSecureData('admin user refreshToken');
    String? termsAndConditionsAcceptFlag =
    await secureStorage.readSecureData('admin terms and conditions flag');
    Map<String, dynamic> savedAdmin= {
      'adminNumber': adminId,
      'accessToken': accToken,
      'refreshToken': refToken,
      'admin terms and conditions flag':termsAndConditionsAcceptFlag
    };
    final String cachedAdmin  = jsonEncode(savedAdmin);
    setState(() {
      if (adminId == null ||
          accToken == null ||
          refToken == null ||
          termsAndConditionsAcceptFlag == null ||
          termsAndConditionsAcceptFlag == "false") {
        admin = null;
      } else {
        admin = cachedAdmin;
        AppConstants.accessToken = savedAdmin['accessToken'];
        AppConstants.refreshToken = savedAdmin['refreshToken'];
        AppConstants.adminNumber = int.parse(savedAdmin['adminNumber']);
        AppConstants.termsAndConditionsAccept=savedAdmin['admin terms and conditions flag'];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SafeArea(
        child:  Column(
          children: [
            Center(
              child: SizedBox(
                  width: double.infinity,
                  child: Image.asset(
                    'assets/images/decoration.png',
                    fit: BoxFit.fitWidth,
                  )),
            ),
            Spacer(),
            Center(
              child: Hero(
                tag: 'logo',
                child: Image.asset(
                  'assets/images/more4u_new.png',
                  height: 209.h,
                  width: 275.w,
                ),
              ),
            ),
            SizedBox(
              height: 8.h,
            ),
            Text(
             // version ??
                  'unknown',
              style: TextStyle(fontSize: 12.sp),
            ),
            Spacer(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 50.w),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  color: Color(0xFF1980ff),
                ),
              ),
            ),
            Spacer(),
            PoweredByCEMEX(),
            SizedBox(
              height: 40.h,
            )
          ],
        )
      ),
    );
  }
}
