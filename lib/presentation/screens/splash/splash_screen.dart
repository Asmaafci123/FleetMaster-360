import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/presentation/screens/home/home_screen.dart';
import 'package:fms/presentation/widgets/powered_by.dart';
import '../../../data/data_sources/secure_storage.dart';
import '../../../data/models/responses/truck_installation_response/truck_installation_response.dart';
import '../truck_login/truck_login_screen.dart';
import '../user_login/user_login_screen.dart';

class SplashScreen extends StatefulWidget {
  static const routeName = 'SplashScreen';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String? user;
  String? userId;
  int? langId;
  InstallTruckResponseModel? installedTruck;

  String? deviceId;
  @override
  void initState()
  {
    super.initState();
    _goNext();
  }
  _goNext() async {
    // await _getAdminData();
    // if (admin == null) {
    //   if (!mounted) return;
    //   Navigator.pushReplacement(
    //       context,
    //       MaterialPageRoute(
    //         builder: (context) => AdminLoginScreen(),
    //       ));
    //
    // } else {
    //   Navigator.of(context).pushNamedAndRemoveUntil(
    //       TruckSelectionScreen.routeName, (Route<dynamic> route) => false);
    // }

    await _getTruckData();
    await _getUserData();
    if(installedTruck==null)
      {
        if (user == null) {
          if (!mounted) return;
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => UserLoginScreen(isAdmin: true,),
              ));
        }
        else {
            Navigator.of(context).pushNamedAndRemoveUntil(
                TruckSelectionScreen.routeName, (Route<dynamic> route) => false);
          }
      }
    else
      {
        if (user == null) {
          if (!mounted) return;
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => UserLoginScreen(isAdmin:false,),
              ));
        }
        else {
          Navigator.of(context).pushNamedAndRemoveUntil(
              TripsScreen.routeName, (Route<dynamic> route) => false);
        }
      }
  }



  _getTruckData()async
  {
    final secureStorage = SecureStorageImpl();
    final truckJson = await secureStorage.readSecureData('installed truck');
    if (truckJson != null) {
      final Map<String, dynamic> jsonMap = jsonDecode(truckJson);
      installedTruck =InstallTruckResponseModel.fromJson(jsonMap);
    }
    else {
      installedTruck=null;
    }

  }
  _getUserData() async {
    final secureStorage = SecureStorageImpl();
    userId = await secureStorage.readSecureData('user Number');
    String? accToken = await secureStorage.readSecureData( 'accessToken');
    String? refToken = await secureStorage.readSecureData('refreshToken');
    String? termsAndConditionsAcceptFlag =
    await secureStorage.readSecureData('terms and conditions flag');
    deviceId= await secureStorage.readSecureData('device id');
    Map<String, dynamic> savedUser= {
      'userNumber': userId,
      'accessToken': accToken,
      'refreshToken': refToken,
      'terms and conditions flag':termsAndConditionsAcceptFlag
    };
    final String cachedAdmin  = jsonEncode(savedUser);
    print("device id : $deviceId");
    setState(() {
      if (userId == null ||
          accToken == null ||
          refToken == null ||
          termsAndConditionsAcceptFlag == null ||
          termsAndConditionsAcceptFlag == "false") {
        user = null;
      } else {
        user = cachedAdmin;
        AppConstants.accessToken = savedUser['accessToken'];
        AppConstants.refreshToken = savedUser['refreshToken'];
       // AppConstants.adminNumber = int.parse(savedUser['adminNumber']);
        AppConstants.userNumber =int.parse(userId??"0");
        AppConstants.deviceId=deviceId;
        AppConstants.termsAndConditionsAccept=savedUser['admin terms and conditions flag'];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child:  Column(
          children: [
            Center(
              child: Hero(
                tag: 'logo',
                child: Image.asset(
                  'assets/logo/fms_logo.png',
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
                  color:AppColors.mainColor,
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
