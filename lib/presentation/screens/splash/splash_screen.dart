import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/app_constants.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/data/data_sources/local_data_source.dart';
import 'package:fms/data/models/location_model/location_model.dart';
import 'package:fms/data/models/sub_trip/sub_trip.dart';
import 'package:fms/data/models/truck_model/truck_model.dart';
import 'package:fms/presentation/screens/fuel/fuel_screen.dart';
import 'package:fms/presentation/screens/home/home_screen.dart';
import 'package:fms/presentation/screens/splsh/splash-screen.dart';
import 'package:fms/presentation/screens/take5/mission/mission_screen.dart';
import 'package:fms/presentation/widgets/powered_by.dart';
import 'package:fms/utilis/dialogs/loading_dialog.dart';
import '../../../data/data_sources/secure_storage.dart';
import '../../../data/models/responses/truck_installation_response/truck_installation_response.dart';
import '../../../data/models/user_model/user_model.dart';
import '../plant_maintenance_screen/plant_maintenance_screen.dart';
import '../take5/Step1/take5_step1.dart';
import '../truck_login/truck_login_screen.dart';
import '../user_login/user_login_screen.dart';

class SplashScreen extends StatefulWidget {
  static const routeName = 'SplashScreen';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>  with SingleTickerProviderStateMixin  {
  String? user;
  String? userId;
  int? langId;
  TruckModel? installedTruck;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  String? deviceId;
  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.2).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.slowMiddle),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    _animationController.forward();
    _goNext();
  }

  _goNext() async {
    await _getTruckData();
    await _getUserData();
    if (installedTruck == null) {
      if (user == null) {
        if (!mounted) return;
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => UserLoginScreen(
                isAdmin: true,
              ),
            ));
      } else {
        Navigator.of(context).pushNamedAndRemoveUntil(
            TruckSelectionScreen.routeName, (Route<dynamic> route) => false);
      }
    } else {
      if (user == null) {
        if (!mounted) return;
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => UserLoginScreen(
                isAdmin: false,
              ),
            ));
      }
      else {
        LocalDataSource localDataSource=LocalDataSourceImpl();
        String? screen=localDataSource.getTake5Step();
        LocationModel? plant=localDataSource.getPlantLocation();
        String? fuelScreen=localDataSource.getFuelScreen();
        if(plant!=null)
          {
            Navigator.of(context).pushNamedAndRemoveUntil(
                SplashWidget.routeName, (Route<dynamic> route) => false);
          }
        else {
          if(fuelScreen!=null)
            {
              Navigator.of(context).pushNamedAndRemoveUntil(
                  FuelScreen.routeName, (Route<dynamic> route) => false);
            }
          else
            {
              if(AppConstants.plantMaintenanceStartTime!=null)
                {
                  Navigator.of(context).pushNamedAndRemoveUntil(
                      PlantMaintenanceScreen.routeName, (Route<dynamic> route) => false);
                }
              else
                {
                  if(screen==null)
                  {
                    Navigator.of(context).pushNamedAndRemoveUntil(
                        TripsScreen.routeName, (Route<dynamic> route) => false);
                  }
                  else
                  {
                    Navigator.of(context).pushNamedAndRemoveUntil(
                        Take5Step1Screen.routeName, (Route<dynamic> route) => false);
                  }
                }
              // Navigator.of(context).pushNamedAndRemoveUntil(
              //     PlantMaintenanceScreen.routeName, (Route<dynamic> route) => false);

            }
        }
      }
    }
  }

  _getTruckData() async {
    final secureStorage = SecureStorageImpl();
    final truckJson = await secureStorage.readSecureData('installed truck');
    final currentSubTripJson =
        await secureStorage.readSecureData('current sub trip');
    if (truckJson != null) {
      final Map<String, dynamic> jsonMap = jsonDecode(truckJson);
      installedTruck = TruckModel.fromJson(jsonMap);
      if (currentSubTripJson != null) {
        final Map<String, dynamic> jsonMapSubTrip =
            jsonDecode(currentSubTripJson);
        AppConstants.currentSubTrip = SubTripModel.fromJson(jsonMapSubTrip);
      }
      AppConstants.installedTruck = installedTruck;
    } else {
      installedTruck = null;
    }
  }

  _getUserData() async {
    final secureStorage = SecureStorageImpl();
    final localDataSource = LocalDataSourceImpl();
    userId = await secureStorage.readSecureData('user Number');
    String? accToken = await secureStorage.readSecureData('accessToken');
    String? refToken = await secureStorage.readSecureData('refreshToken');
    String? termsAndConditionsAcceptFlag =
        await secureStorage.readSecureData('terms and conditions flag');
    deviceId = await secureStorage.readSecureData('device id');
    final userJson = await secureStorage.readSecureData('user model');
    final startTime=await secureStorage.readSecureData('maintenance start time');
    AppConstants.maintenanceStartDateTime= DateTime.parse(startTime??DateTime.now().toString());
    AppConstants.stopModel=localDataSource.getStopStartTime();
    AppConstants.take5dataModel=localDataSource.getTake5MasterData();
    AppConstants.plant=localDataSource.getPlantLocation();
    final startTimeString = await secureStorage.readSecureData('plant maintenance start time');
    AppConstants.plantMaintenanceStartTime = startTimeString != null
        ? DateTime.tryParse(startTimeString)
        : null;
    final maintenanceStartDateTimeString = await secureStorage.readSecureData('maintenance start time');
    AppConstants.maintenanceStartDateTime = maintenanceStartDateTimeString!= null
        ? DateTime.tryParse(maintenanceStartDateTimeString)
        : null;
    AppConstants.loadingUnLoadingDateTime=await localDataSource.getLoadingUnLoadingStartTime();
    if(userJson != null){
      AppConstants.userModel = UserModel.fromJson(json.decode(userJson?? ""));
    }
    Map<String, dynamic> savedUser = {
      'userNumber': userId,
      'accessToken': accToken,
      'refreshToken': refToken,
      'terms and conditions flag': termsAndConditionsAcceptFlag
    };
    final String cachedAdmin = jsonEncode(savedUser);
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
        AppConstants.userNumber = int.parse(userId ?? "0");
        AppConstants.deviceId = deviceId;
        AppConstants.termsAndConditionsAccept =
            savedUser['admin terms and conditions flag'];
      }
    });
  }
  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
          child: Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),
                  Center(
                    child: AnimatedBuilder(
                      animation: _animationController,
                      builder: (context, child) {
                        return FadeTransition(
                          opacity: _fadeAnimation,
                          child: Transform.scale(
                            scale: _scaleAnimation.value,
                            child: child,
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Image.asset("assets/images/splash_image_1.png"),
                      ),
                    ),
                  ),
                  const Spacer(),
                  const CircularProgressIndicator(
                    color: AppColors.mainColor,
                    backgroundColor: Colors.white,
                    strokeWidth: 2.5,
                  ),
                  SizedBox(height: 25.h),
                ],
              ),
            ],
          )),
    );
  }
}
