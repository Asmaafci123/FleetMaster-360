import 'dart:async';
import 'dart:math';
import 'dart:ui';
import 'dart:io' show Directory, Platform;

import 'package:carousel_slider/carousel_slider.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animarker/core/ripple_marker.dart';
import 'package:flutter_animarker/widgets/animarker.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fms/core/constants/keys.dart';
import 'package:fms/core/thems/app_colors.dart';
import 'package:fms/data/models/location_model/location_model.dart';
import 'package:fms/presentation/screens/fuel/fuel_screen.dart';
import 'package:fms/presentation/screens/on_Road/widgets/destinations_group.dart';
import 'package:fms/presentation/screens/on_Road/widgets/fuel_dialog.dart';
import 'package:fms/presentation/screens/on_Road/widgets/maintenance_dialog.dart';
import 'package:fms/presentation/screens/on_Road/widgets/stop_dialog.dart';
import 'package:fms/presentation/screens/on_Road/widgets/stop_dialog_info.dart';
import 'package:fms/presentation/screens/on_Road/widgets/trip_info.dart';
import 'package:fms/presentation/screens/plant_maintenance_screen/plant_maintenance_screen.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_strings.dart';
import '../../../data/data_sources/local_data_source.dart';
import '../../../data/data_sources/sqlite.dart';
import '../../../data/models/job_site_model/job_site_model.dart';
import '../../../data/models/risk_model/risk_model.dart';
import '../../../data/models/user_data_model/user_data_model.dart';
import '../../../logic/on_road/on_road_cubit.dart';
import '../../../logic/on_road/on_road_state.dart';
import '../../../utilis/dialogs/loading_dialog.dart';
import '../../../utilis/dialogs/message_dialog.dart';
import '../../helper.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_drawer.dart';
import '../maintenance/widgets/time_unit.dart';
import 'bloc/job_site_bloc.dart';
import 'bloc/risk_bloc.dart';
import 'bloc/trip-bloc.dart';
import 'bloc/trip-events.dart';
import 'bloc/trip-state.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TripsWidget extends StatefulWidget {
  static const routeName = 'TripsWidget';

  const TripsWidget({super.key});

  @override
  TripsWidgetState createState() => TripsWidgetState();
}

enum TtsState { playing, stopped, paused, continued }

class TripsWidgetState extends State<TripsWidget> {
  Completer<GoogleMapController> _controller = Completer();
  TripBloc _bloc = TripBloc();
  RiskBloc _blocRisk = RiskBloc();
  JobSiteBloc _blocJobSite = JobSiteBloc();
  FlutterTts? flutterTts;

  LatLng _center = LatLng(0.5937, 0.9629);
  LatLng _currentRiskPosition = LatLng(27.2134, 31.4456);
  MapType _currentMapType = MapType.normal;
  // Position currentLocation;
  final double cameraZoom = 15;
  final double cameraTilt = 80;
  final double cameraBearing = 30;
  final double cameraZoomIn = 15;
  CameraPosition? initialCameraPosition;
// the user's initial location and current location
// as it moves
  Position? currentLocation;
// wrapper around the location API
  Position? lastLocation;
  // CameraPosition _cameraPosition =
  //     CameraPosition(zoom: 15, target: LatLng(0.5937, 0.9629));
  CameraPosition _cameraPosition =
      CameraPosition(zoom: 15, target: LatLng(30.0444, 31.2357));
  bool addEnable = true;
  bool removeEnable = true;
  String currentLang = 'ar';

  // Map<MarkerId, Marker> markers = <MarkerId, Marker>{};

  Set<Marker> markers = Set<Marker>();
  // Set<Marker> markersRed = Set<RippleMarker>();
  RippleMarker? markerRed;
  final markersRed = <MarkerId, Marker>{};

  // Map<MarkerId, Marker> markersRed = <MarkerId, Marker>{};

  String googleAPiKey = googleAPIKey;
  //List<RiskModel> allLocations = [];
  List<RiskModel> validRisks = [];
  List<RiskModel> repeatRisks = [];
  List<RiskModel> runRisks = [];
  RiskModel? currentTrip;
  RiskModel? newRisk;

  bool showInfo = false;
  BitmapDescriptor? bitmapDescriptorRed;
  BitmapDescriptor? bitmapDescriptorGreen;
  BitmapDescriptor? bitmapDescriptorBlue;
  UserDataModel? userData;

  TtsState ttsState = TtsState.stopped;

  get isPlaying => ttsState == TtsState.playing;
  get isStopped => ttsState == TtsState.stopped;
  get isPaused => ttsState == TtsState.paused;
  get isContinued => ttsState == TtsState.continued;

  StreamSubscription<Position>? positionStream;

  String resultText = "";
  bool isFirstTime = false;
  Map<PolylineId, Polyline> polylines = {};
  List<LatLng> polylineCoordinates = [];
  List<LatLng> polylineCoordinates2 = [];
  PolylinePoints polylinePoints = PolylinePoints();
  Set<Polyline> polyline = Set<Polyline>();
  String? filePath;
  //static const eventChannel = EventChannel('com.example.fms/gamepad_channel');
  StreamSubscription? _eventChannel;
  int index = 0;

  List<JobSiteModel> imgList = [];
  List<Widget> imageSliders = [];
  List<JobSiteModel> jobSitesData = [];
  List<JobSiteModel> itemsOfJobSites = [];
  JobSiteModel? selectedJobSite;
  int initPage = 0;
  int lastIndex = 0;
  CarouselSliderController buttonCarouselController =
      CarouselSliderController();
  GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();
  RippleMarker? tuckMarker;
  bool isSpeak = false;
  int remainingTime = DateTime.now()
      .difference(AppConstants.stopModel?.startTime ?? DateTime.now())
      .inSeconds;
  double getBearing(LatLng start, LatLng end) {
    return Geolocator.bearingBetween(
      start.latitude,
      start.longitude,
      end.latitude,
      end.longitude,
    );
  }

  double? shortestDistance = double.maxFinite;
  Future<void> _determinePosition() async {
    Position position = await Geolocator.getCurrentPosition();
    setState(() {
      _cameraPosition = CameraPosition(
        target: LatLng(position.latitude, position.longitude),
        zoom: 15,
      );
    });
  }

  @override
  void initState() {
    _determinePosition();
    final localDataSource = LocalDataSourceImpl();
    final data = localDataSource.getStopStartTime();
    AppConstants.stopModel = data;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (AppConstants.stopModel != null) {
        OnRoadCubit.get(context).startMaintenanceTimer();
        showGeneralDialog(
          context: context,
          barrierDismissible: false,
          barrierLabel: "",
          transitionDuration: Duration(milliseconds: 500),
          pageBuilder: (context, animation, secondaryAnimation) {
            return IntrinsicHeight(
              child: FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: Tween<double>(begin: 0.8, end: 1.0).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutBack,
                    ),
                  ),
                  child: BlocBuilder<OnRoadCubit, OnRoadStates>(
                    builder: (context, state) {
                      var cubit = OnRoadCubit.get(context);
                      return AlertDialog(
                        title: Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            child: Text(
                              AppConstants.stopModel?.type == "Ban"
                                  ? AppConstants.stopModel?.causeOfFailure ?? ""
                                  : "العطل قيد التنفيذ",
                              style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w800,
                                color: AppColors.mainColor,
                                fontFamily: "Almarai",
                              ),
                            ),
                          ),
                        ),
                        content: SingleChildScrollView(
                          child: Column(
                            children: [
                              Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      TimeUnit(
                                        value: (cubit.elapsedTimeMaintenance
                                                .inSeconds) ~/
                                            3600,
                                        unit: "ساعة",
                                        dividerFlag: true,
                                      ),
                                      SizedBox(width: 16.w),
                                      TimeUnit(
                                        value: (cubit.elapsedTimeMaintenance
                                                .inSeconds) ~/
                                            60,
                                        unit: "دقيقة",
                                        dividerFlag: true,
                                      ),
                                      SizedBox(width: 16.w),
                                      TimeUnit(
                                        value: (cubit.elapsedTimeMaintenance
                                                .inSeconds) %
                                            60,
                                        unit: "ثانية",
                                        dividerFlag: false,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(height: 20.h),
                              Divider(
                                indent: 40.w,
                                endIndent: 40.w,
                                color: AppColors.greyColor,
                                thickness: 0.3,
                              ),
                              SizedBox(height: 20.h),
                              StopDialogInfo(
                                title: AppConstants.stopModel?.type == "Ban"
                                    ? "سبب التوقف"
                                    : "📌 سبب العطل:",
                                value: AppConstants.stopModel?.causeOfFailure ??
                                    "",
                              ),
                              StopDialogInfo(
                                title: "🛠️ طريقة التعامل:",
                                value: AppConstants.stopModel?.type == "Ban"
                                    ? ""
                                    : cubit.selectedWayToDealWithTruckBreakdowns
                                            ?.name ??
                                        "",
                              ),
                              StopDialogInfo(
                                title: "📝 ملاحظات:",
                                value: AppConstants.stopModel?.driverComment ??
                                    "لا توجد ملاحظات",
                              ),
                              SizedBox(height: 20.h),
                              ElevatedButton(
                                onPressed: () {
                                  cubit.sendStopEndTime("Ban");
                                },
                                child: Text(
                                  AppConstants.stopModel?.type == "Ban"
                                      ? "✅  إنهاء التوقف"
                                      : "✅  إنهاء الصيانة",
                                  style: TextStyle(
                                      fontFamily: "Almarai", fontSize: 14.sp),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            );
          },
        );
      }
    });
    setSourceAndDestinationIcons();
    setInitialLocation();
    initializeTts();
    _bloc.add(GetTripEvent());
    super.initState();
  }

  double shortestDistanceForDesign = 0;
  void _onMapCreated(GoogleMapController controller) async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        print("Location permission denied.");
        return;
      }
    }
    _controller.complete(controller);
    positionStream = Geolocator.getPositionStream(
      locationSettings: AndroidSettings(
        distanceFilter: 50,
        accuracy: LocationAccuracy.high,
      ),
    ).listen((Position position) async {
      double bearing = getBearing(
          LatLng(
              currentLocation?.latitude ?? 0, currentLocation?.longitude ?? 0),
          LatLng(position.latitude, position.longitude));
      currentLocation = position;
      _center = LatLng(
          currentLocation?.latitude ?? 0, currentLocation?.longitude ?? 0);
      if (AppConstants.plant == null) {
        LocationModel? nearestDestination;
        double remain = 0;
        List<LocationModel> fromLocations =
            AppConstants.currentSubTrip?.fromLocations ?? [];
        List<LocationModel> toLocations =
            AppConstants.currentSubTrip?.toLocations ?? [];
        bool hasRemainingFromLocations = fromLocations.any((loc) =>
            loc.locationStatus ??
            false); // على الاقل واحد true متاح اقدر انزل منه
        List<LocationModel> activeLocations =
            hasRemainingFromLocations ? fromLocations : toLocations;
        for (LocationModel destination in activeLocations) {
          double distance = Geolocator.distanceBetween(
            currentLocation!.latitude,
            currentLocation!.longitude,
            destination.lat!,
            destination.lng!,
          );
          if (shortestDistance == null || distance < shortestDistance!) {
            shortestDistance = distance;
            remain = destination.remainqty ?? 0;
            shortestDistanceForDesign =
                double.parse(shortestDistance!.toStringAsFixed(5));
            nearestDestination = destination;
          }
        }
        if (nearestDestination != null && shortestDistance != null) {
          double speed = position.speed;
          if (speed > 0) {
            double estimatedTimeInSeconds = shortestDistance! / speed;
            Duration duration =
                Duration(seconds: estimatedTimeInSeconds.round());
            if (shortestDistance != null &&
                shortestDistance! < 4000 &&
                remain > 0) {
              OnRoadCubit.get(context)
                  .sendArrivalData(nearestDestination.tripLocationId ?? 0);
              if (!hasRemainingFromLocations && !isSpeak) {
                var result = await sortLocationsAndGetMinDistance(toLocations);
                List<LocationModel> sortedList = result[
                    'sortedLocations']; // أو result['sortedLocations'] لو استخدمت Map
                double minDist = result['minDistance'];
                showDialog(
                  context: context,
                  builder: (context) {
                    return Dialog(
                      backgroundColor: Color(0xFFf9f9f9),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15.r)),
                      child: DestinationsGroup(
                        view: false,
                        locations: sortedList,
                        title: "نقاط التسليم",
                        minDistance: minDist,
                      ),
                    );
                  },
                );
              } else if (hasRemainingFromLocations && !isSpeak) {
                var result =
                    await sortLocationsAndGetMinDistance(fromLocations);
                List<LocationModel> sortedList = result[
                    'sortedLocations']; // أو result['sortedLocations'] لو استخدمت Map
                double minDist = result['minDistance'];
                showDialog(
                  context: context,
                  builder: (context) {
                    return Dialog(
                      backgroundColor: Color(0xFFf9f9f9),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15.r)),
                      child: DestinationsGroup(
                        view: false,
                        locations: sortedList,
                        title: "نقاط التحميل",
                        minDistance: minDist,
                      ),
                    );
                  },
                );
              }
            }
          } else {
            print("السرعة صفر، لا يمكن حساب الوقت المقدر.");
          }
        }
      } else {
        double distance = Geolocator.distanceBetween(
          currentLocation!.latitude,
          currentLocation!.longitude,
          AppConstants.plant!.lat!,
          AppConstants.plant!.lng!,
        );
        if (distance < 1000) {
          OnRoadCubit.get(context)
              .sendArrivalData(AppConstants.plant!.tripLocationId ?? 0);
          showMessageDialog(
            context: context,
            isSucceeded: true,
            message: "تم الوصول لمصنع اسمنت اسيوط",
            //onPressedOk: () => Navigator.pop(context),
          );
        }
      }
      _bloc.add(GetTripEvent());
    }, onError: (error) {
      print("Error in position stream: $error");
    });
  }

  Set<Polyline> _polylines = {};

  initializeTts() {
    flutterTts = FlutterTts();
    flutterTts?.setStartHandler(
      () {
        ttsState = TtsState.playing;
        isSpeak = true;
      },
    );
    flutterTts?.setCompletionHandler(() {
      ttsState = TtsState.stopped;
      isSpeak = false;
    });
    flutterTts?.setCancelHandler(() {
      ttsState = TtsState.stopped;
    });
    flutterTts?.setErrorHandler((msg) {
      ttsState = TtsState.stopped;
    });
    setTtsLanguage();
    flutterTts?.setVolume(1);
    flutterTts?.setSpeechRate(0.6);
    flutterTts?.setPitch(1);
  }

  void setTtsLanguage() async {
    // flutterTts.getLanguages.then((value) => print(value));
    var lang = currentLang == 'fil'
        ? "fil-PH"
        : currentLang == 'en'
            ? "en-US"
            : currentLang == 'hi'
                ? "hi-IN"
                : currentLang == 'ur'
                    ? "ur-PK"
                    : currentLang == 'es'
                        ? "es-ES"
                        : "ar";
    flutterTts?.setLanguage('ar');
  }

  setSourceAndDestinationIcons() async {
    bitmapDescriptorRed = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration(devicePixelRatio: 2.0),
      'assets/images/flag.png',
    );
    bitmapDescriptorGreen = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration(devicePixelRatio: 2.0),
      'assets/images/green-flag.png',
    );
    bitmapDescriptorBlue = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration(devicePixelRatio: 2.0),
      'assets/images/truck2.png',
    );
  }

  void setInitialLocation() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      // if (permission == LocationPermission.denied) {
      //   print("ERROR: Location permissions are denied");
      //   return;
      // }
      currentLocation = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      if (currentLocation != null) {
        _center = LatLng(
            currentLocation?.latitude ?? 0, currentLocation?.longitude ?? 0);
        _cameraPosition = CameraPosition(
          zoom: cameraZoom,
          target: LatLng(
              currentLocation?.latitude ?? 0, currentLocation?.longitude ?? 0),
        );
        CameraUpdate update = CameraUpdate.newCameraPosition(_cameraPosition);
        // _mapController.moveCamera(update);
        // _cameraPosition = CameraPosition(
        //   zoom: cameraZoomIn,
        //   target: _center,
        // );
        final GoogleMapController controller = await _controller.future;
        controller.animateCamera(update);
      }
    }
    //
    // if (permission == LocationPermission.deniedForever) {
    //   print(
    //       "ERROR: Location permissions are permanently denied. Open settings.");
    //   //  await openAppSettings();
    //   return;
    // }
  }

  addNewRisk() {
    _bloc.add(AddHazarEvent());
  }

  removeRisk() {
    removeEnable = false;
    _bloc.add(RemoveHazarEvent(risk: currentTrip!));
  }

  completeShipment() {
    _bloc.add(CompleteTripEvent());
  }

  startShipment() {
    _bloc.add(StartTripEvent());
  }

  Future _speak(_newVoiceText) async {
    if (_newVoiceText != null) {
      if (_newVoiceText.isNotEmpty) {
        isSpeak = true;
        await flutterTts?.setLanguage("ar");
        for (int i = 0; i < 2; i++) {
          await flutterTts?.awaitSpeakCompletion(true);
          await flutterTts?.speak(_newVoiceText);
        }
        isSpeak = false;
      }
    }
  }

  Future _speakSlider(_newVoiceText) async {
    flutterTts?.stop();
    if (_newVoiceText != null) {
      if (_newVoiceText.isNotEmpty) {
        await flutterTts?.awaitSpeakCompletion(true);
        await flutterTts?.speak(_newVoiceText);
      }
    }
  }

  String distanceText(distance) {
    final di = (distance / 1000).toString().substring(0, 3);
    var record = '';
    if (currentLang == 'ar') {
      record = " على بُعد $di كيلو متر";
    } else if (currentLang == 'fil') {
      record = "$di kilometers ang layo";
    } else if (currentLang == 'hi') {
      record = " $di किमी दूर";
    } else if (currentLang == 'ur') {
      record = " $di کلومیٹر دور ";
    } else {
      record = " $di kilometers away";
    }
    return record;
  }

  show(
      {required String message,
      required String title,
      required bool flag,
      FutureOr<Null> Function()? computation}) {
    AlertDialog alert = AlertDialog(
      title: Center(
          child: Text(
        // translator.translate(title),
        title,
        style: TextStyle(
            fontSize: 20,
            fontFamily: "Almarai",
            fontWeight: FontWeight.w600,
            color: flag ? Colors.green : Colors.red),
      )),
      content: Text(
        //translator.translate(message),
        message,
        style: TextStyle(
            fontSize: 16, fontFamily: "Almarai", fontWeight: FontWeight.w400),
      ),
      contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 15),
    );
    showDialog(
      context: context,
      builder: (BuildContext context) {
        Future.delayed(
            Duration(seconds: 2),
            //    () {
            // Navigator.of(context).pop();

            //}
            computation);
        return alert;
      },
    );
  }

  // moveCamera() async {
  //   _center = LatLng(currentLocation?.latitude??0, currentLocation?.longitude??0);
  //   _cameraPosition = CameraPosition(zoom: cameraZoom, target: _center);
  //
  //   final GoogleMapController controller = await _controller.future;
  //   controller.animateCamera(CameraUpdate.newCameraPosition(_cameraPosition));
  // }

  _launchCaller() {
    _bloc.add(SupportMobileEvent());
  }

  _callSupport(mobile) async {
    final url = "tel:$mobile";
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  void runRisk(RiskModel risk) async {
    await _getPolyline(
        originLatitude: currentLocation?.latitude ?? "0",
        originLongitude: currentLocation?.longitude ?? "0",
        destLatitude: double.parse(risk.lat ?? "0"),
        destLongitude: double.parse(risk.long ?? "0"),
        riskID: risk.risk_ID.toString());
    if (!_blocRisk.isClosed) {
      _blocRisk.add(RunRiskEvent(risk: risk));
    }
    removeEnable = true;
    var riskText = (currentLang == 'en') ? risk.risk_EN : risk.risk_AR;
    currentTrip = risk;
    var record = distanceText(risk.distance ?? 0);
    riskText = '$riskText $record';
    _speak(riskText);
    Future.delayed(const Duration(seconds: 20), () async {
      runRisks.removeWhere((elRisk) => elRisk.risk_ID == risk.risk_ID);
      markers.removeWhere((el) => el.markerId.value == risk.risk_ID.toString());
      setInitialLocation();
      var id = 'risk${risk.risk_ID}';
      markerRed = new RippleMarker(
          // visible: false,
          markerId: MarkerId(id),
          position: LatLng(double.parse(risk.lat!), double.parse(risk.long!)),
          ripple: false, //Ripple state
          infoWindow: InfoWindow(title: risk.risk_AR, snippet: risk.risk_EN),
          icon: bitmapDescriptorGreen,
          onTap: null,
          consumeTapEvents: true);
      // final Marker marker = Marker(
      //   markerId: MarkerId(id),
      //   position: LatLng(double.parse(risk.lat), double.parse(risk.long)),
      //   icon: bitmapDescriptorGreen,
      //   consumeTapEvents: true,
      //   onTap: null,
      // );
      markersRed[MarkerId(id)] = markerRed!;
      // final Marker marker = Marker(
      //   markerId: MarkerId(risk.riskId.toString()),
      //   position: LatLng(double.parse(risk.lat), double.parse(risk.long)),
      //   icon: bitmapDescriptorGreen,
      //   consumeTapEvents: true,
      //   onTap: null,
      // );
      // markers.add(marker);
      // markers.add(marker);
      repeatRisks.add(risk);
      polyline.removeWhere(
          (element) => element.polylineId.value == risk.risk_ID.toString());
      if (!_blocRisk.isClosed) {
        _blocRisk.add(DoneRiskEvent(risk: risk));
      }
    });
  }

  updateRiskData(RiskModel risk) async {
    await DBHelper.updateWhere(
        done: 0, distance: risk.distance!, riskId: risk.risk_ID!);
  }

  void runRepeatRisk(RiskModel risk) async {
    await _getPolyline(
        originLatitude: currentLocation?.latitude,
        originLongitude: currentLocation?.longitude,
        destLatitude: double.parse(risk.lat!),
        destLongitude: double.parse(risk.long!),
        riskID: risk.risk_ID.toString());
    _blocRisk.add(RunRepeatRiskEvent(risk: risk));
    removeEnable = true;
    var riskText = (currentLang == 'en') ? risk.risk_EN : risk.risk_AR;
    newRisk = risk;
    var record = distanceText(risk.distance);
    riskText = '$riskText $record';
    _speak(riskText);
    Future.delayed(const Duration(seconds: 20), () async {
      repeatRisks.removeWhere((elRisk) => elRisk.risk_ID == risk.risk_ID);
      setInitialLocation();

      // var id = 'repeatRisk${risk.riskId}';
      var id = 'risk${risk.risk_ID}';
      markerRed = new RippleMarker(
          markerId: MarkerId(id),
          position: LatLng(
              double.parse(risk.lat ?? "0"), double.parse(risk.long ?? "0")),
          ripple: false, //Ripple state
          infoWindow: InfoWindow(title: risk.risk_AR, snippet: risk.risk_AR),
          icon: bitmapDescriptorGreen,
          onTap: null,
          consumeTapEvents: true);
      markersRed[MarkerId(id)] = markerRed!;
      polyline.removeWhere(
          (element) => element.polylineId.value == risk.risk_ID.toString());
      _blocRisk.add(DoneRepeatRiskEvent());
    });
  }

  repeatRisk() {
    if (runRisks.isEmpty) {
      for (var element in repeatRisks) {
        double distanceInMeters = Geolocator.distanceBetween(
            currentLocation?.latitude ?? 0,
            currentLocation?.longitude ?? 0,
            double.parse(element.lat!),
            double.parse(element.long!));
        // print('Distance for repeat ${element.riskId}::=> $distanceInMeters, Done ${element.done}');
        //element.distance = distanceInMeters;
        element = element.copyWith(distance: distanceInMeters);
        // repeatRisks.firstWhere((el) => el.riskId == element.riskId).distance =
        //     distanceInMeters;
        // repeatRisks
        //     .firstWhere((el) => el.risk_ID == element.risk_ID)
        //     .copyWith(distance: distanceInMeters);
        int index =
            repeatRisks.indexWhere((el) => el.risk_ID == element.risk_ID);
        if (index != -1) {
          setState(() {
            // Ensure UI updates if this is inside a Flutter widget
            repeatRisks[index] =
                repeatRisks[index].copyWith(distance: distanceInMeters);
          });
        }
        if (distanceInMeters > 1000) {
          repeatRisks.removeWhere((el) => el.risk_ID == element.risk_ID);
        }
      }
      currentRepeatRisk();
    }
  }

  currentRepeatRisk() {
    repeatRisks.sort((a, b) => a.distance!.compareTo(b.distance!));
    if (repeatRisks.isNotEmpty) {
      Future.delayed(const Duration(seconds: 5), () {
        if (repeatRisks.isNotEmpty) runRepeatRisk(repeatRisks.first);
      });
    }
  }

  calculateRisks() {
    // runRisks
    if (currentTrip?.risk_ID == null && runRisks.isEmpty) {
      isFirstTime = true;
    }
    for (var element in validRisks) {
      final exitRisk =
          runRisks.indexWhere((el) => el.risk_ID == element.risk_ID);
      if (exitRisk != -1 && currentTrip?.risk_ID != element.risk_ID) {
        runRisks[exitRisk] = element;
      }
      if (exitRisk == -1) {
        runRisks.add(element);
        final Marker marker = Marker(
          markerId: MarkerId(element.risk_ID.toString()),
          position:
              LatLng(double.parse(element.lat!), double.parse(element.long!)),
          icon: bitmapDescriptorRed!,
          consumeTapEvents: true,
          onTap: null,
        );
        markers.add(marker);
      }
    }
    if (currentTrip?.risk_ID == null && isFirstTime) {
      currentRisk();
    }
  }

  currentRisk() {
    runRisks.sort((a, b) {
      if (a.distance == null && b.distance == null) {
        return 0; // Both null, consider them equal
      }
      if (a.distance == null) return 1; // Null values go to the end
      if (b.distance == null) return -1; // Non-null values come first
      return a.distance!.compareTo(b.distance!);
    });

    if (runRisks.isNotEmpty) {
      Future.delayed(const Duration(seconds: 10), () {
        if (runRisks.isNotEmpty) runRisk(runRisks.first);
      });
    }
  }

  showAsBottomSheet() {
    if (runRisks.isEmpty) _bloc.add(GetJobSiteRisksEvent());
  }

  void runBottomSheetContainer(context) async {
    return showModalBottomSheet<void>(
        context: context,
        builder: (context) {
          return Container(
            height: 800,
            padding: EdgeInsetsDirectional.only(start: 5, end: 5),
            child: Column(
              children: [
                SizedBox(
                  height: 20,
                ),
                Center(
                  child: Text(
                    // translator.translate('selectJobSite'),
                    'selectJobSite',
                    style: TextStyle(
                        fontFamily: "Almarai",
                        fontWeight: FontWeight.w400,
                        color: Colors.teal,
                        fontSize: 24),
                  ),
                ),
                SizedBox(
                  height: 25,
                ),
                BlocBuilder<JobSiteBloc, JobSiteState>(
                    bloc: _blocJobSite,
                    builder: (context, state) {
                      // return widget here based on BlocA's state
                      if (state is ChangeJobSiteRiskState) {
                        lastIndex = state.indexList!;
                      }
                      if (state is ChangeJobSiteState) {
                        lastIndex = 0;
                        imgList = state.jobSiteRiskList!.data!;
                        if (imgList.length > 0) {
                          imageSliders = state.jobSiteRiskList!.data!
                              .map((JobSiteModel item) => Container(
                                    child: Container(
                                      child: ClipRRect(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5.0)),
                                          child: Stack(
                                            children: <Widget>[
                                              Image.network(item.image,
                                                  fit: BoxFit.cover,
                                                  width: 1000.0),
                                              Positioned(
                                                bottom: 0.0,
                                                left: 0.0,
                                                right: 0.0,
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        Color.fromARGB(
                                                            200, 0, 0, 0),
                                                        Color.fromARGB(
                                                            0, 0, 0, 0)
                                                      ],
                                                      begin: Alignment
                                                          .bottomCenter,
                                                      end: Alignment.topCenter,
                                                    ),
                                                  ),
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: 10.0,
                                                      horizontal: 20.0),
                                                  child: Text(
                                                    (currentLang == 'en')
                                                        ? item.riskEn
                                                        : item.riskAr,
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 20.0,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          )),
                                    ),
                                  ))
                              .toList();
                          var text = (currentLang == 'en')
                              ? imgList.first.riskEn
                              : imgList.first.riskAr;
                          _speakSlider(text);
                        }
                      }
                      return Container(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              SizedBox(
                                height: 25,
                              ),
                              if (state is LoadingJobSiteState)
                                CircularProgressIndicator(),
                              (imgList.length > 0)
                                  ? Column(
                                      children: [
                                        CarouselSlider(
                                          carouselController:
                                              buttonCarouselController,
                                          items: imageSliders,
                                          options: CarouselOptions(
                                            enlargeCenterPage: true,
                                            // height: 350,
                                            aspectRatio: 16 / 9,
                                            viewportFraction: 0.8,
                                            initialPage: initPage,
                                            enableInfiniteScroll: false,
                                            reverse: false,
                                            autoPlay: true,
                                            autoPlayInterval:
                                                Duration(seconds: 10),
                                            autoPlayAnimationDuration:
                                                Duration(milliseconds: 800),
                                            autoPlayCurve: Curves.fastOutSlowIn,
                                            onPageChanged: (index, reason) {
                                              print('$index,$reason');
                                              var text = '';
                                              if (reason ==
                                                      CarouselPageChangedReason
                                                          .timed &&
                                                  index < lastIndex) {
                                                text = (currentLang == 'en')
                                                    ? imgList.first.riskEn
                                                    : imgList.first.riskAr;
                                                _speakSlider(text);
                                              } else {
                                                text = (currentLang == 'en')
                                                    ? imgList[index].riskEn
                                                    : imgList[index].riskAr;
                                                _speakSlider(text);
                                              }
                                              lastIndex = index;
                                              _blocJobSite.add(
                                                  ChangeJobSiteRiskEvent(
                                                      index: index));
                                            },
                                            pageSnapping: true,
                                            scrollDirection: Axis.horizontal,
                                          ),
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            Flexible(
                                              child: ElevatedButton(
                                                onPressed: () =>
                                                    buttonCarouselController
                                                        .previousPage(),
                                                child: Text('←'),
                                              ),
                                            ),
                                            Center(
                                                child: Text(
                                              "${lastIndex + 1} /${imgList.length}",
                                              style: TextStyle(
                                                  color: Colors.black),
                                            )),
                                            Flexible(
                                              child: ElevatedButton(
                                                onPressed: () =>
                                                    buttonCarouselController
                                                        .nextPage(),
                                                child: Text('→'),
                                              ),
                                            ),
                                            //   imgList.asMap().entries.map((entry) {
                                            //   return GestureDetector(
                                            //     // onTap: () => buttonCarouselController.animateToPage(entry.key),
                                            //     child: Container(
                                            //       width: 15.0,
                                            //       height: 15.0,
                                            //       margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
                                            //       decoration: BoxDecoration(
                                            //           shape: BoxShape.rectangle,
                                            //           color: (Theme.of(context).brightness == Brightness.dark
                                            //               ? Colors.white
                                            //               : Colors.teal)
                                            //               .withOpacity(1)),
                                            //       child: Center(
                                            //         child: Text("${state.indexList +1}",style: TextStyle(
                                            //           color: Colors.white
                                            //         ),),
                                            //       ),
                                            //     ),
                                            //   );
                                            // }).toList()
                                          ],
                                        ),
                                      ],
                                    )
                                  : Column(
                                      children: <Widget>[
                                        Text('noData'),
                                        SizedBox(
                                          height: 10,
                                        ),
                                        Container(
                                            height: 200,
                                            child: SvgPicture.asset(
                                              "assets/images/empty1.svg",
                                            )),
                                      ],
                                    )
                            ],
                          ),
                        ),
                      );
                      //
                    }),
              ],
            ),
          );
        });
  }
  //End Functions

  @override
  void dispose() {
    _bloc.close();
    _blocJobSite.close();
    _blocRisk.close();
    positionStream?.cancel();
    flutterTts?.stop();
    // _myRecorder.closeAudioSession();
    // _myRecorder = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final arg = ModalRoute.of(context)?.settings.arguments as UserModel;
    // if (arg != null) userData = arg;
    // userData = UserDataModel(
    //     mobile: "11233",
    //     shipmentId: '1',
    //     country: "Egypt",
    //     supportNo: "11",
    //     company: "Cement",
    //     location_model: "");
    return BlocProvider(
      create: (context) => TripBloc(),
      child: Scaffold(
          backgroundColor: Colors.white,
          drawer: CustomDrawer(),
          appBar: CustomAppBar(
              title: "", onMenuPressed: () {}, onNotificationPressed: () {}),
          body: SafeArea(
            child: Container(
              child: BlocListener<TripBloc, BaseTripState>(
                bloc: _bloc,
                listener: (context, state) {
                  if (state is TripSuccessState) {
                    validRisks.clear();
                    final tripData = state.trips.data;
                    for (var element in tripData) {
                      double distanceInMeters = Geolocator.distanceBetween(
                          currentLocation?.latitude ?? 0,
                          currentLocation?.longitude ?? 0,
                          double.parse(element.lat!),
                          double.parse(element.long!));
                      element = element.copyWith(distance: distanceInMeters);
                      if (distanceInMeters < 1000 &&
                          (element.done == 0 || element.done == null)) {
                        validRisks.add(element);
                      } else if (distanceInMeters > 1000 && element.done == 1) {
                        updateRiskData(element);
                      }
                    }
                    calculateRisks();
                    if (currentTrip?.risk_ID == null &&
                        newRisk?.risk_ID == null) {
                      setState(() {
                        _cameraPosition = CameraPosition(
                          zoom: cameraZoom,
                          target: _center,
                        );
                        _controller.future.then((controller) => controller
                            .animateCamera(CameraUpdate.newCameraPosition(
                                _cameraPosition)));
                      });
                    }
                  }
                  if (state is GetJobSiteRisksSuccessState) {
                    itemsOfJobSites.clear();
                    selectedJobSite = null;
                    if (imgList.isNotEmpty) imgList.clear();
                    if (imageSliders != null) imageSliders.clear();
                    //    jobSitesData = state.jobSiteList.data;
                    //   final Map<String, JobSite> jobSiteMap = new Map();
                    //   jobSitesData.forEach((JobSite item) {
                    //     jobSiteMap[item.jobsiteId] = item;
                    //   });
                    // itemsOfJobSites = jobSiteMap.values.toList();
                    final jobSiteData = state.jobSiteList.data;
                    jobSiteData!.forEach((element) {
                      double distanceInMeters = Geolocator.distanceBetween(
                          currentLocation?.latitude ?? 0,
                          currentLocation?.longitude ?? 0,
                          double.parse(element.lat),
                          double.parse(element.long));
                      if (distanceInMeters < 1000) {
                        itemsOfJobSites.add(element);
                      }
                    });
                    itemsOfJobSites = itemsOfJobSites.length > 0
                        ? itemsOfJobSites
                        : jobSiteData;
                    runBottomSheetContainer(context);
                  }
                  //  if (state is TripLoadingState) loadingAlertDialog(context);
                  if (state is TripStartState) {
                    Navigator.of(context).pop();
                    // Navigator.of(context).pushNamedAndRemoveUntil(
                    //     LoginWidget.routeName, (Route<dynamic> route) => false);
                  }
                  if (state is TripFailedState) {
                    Navigator.of(context).pop();
                    show(
                        title: "errorTitle",
                        flag: false,
                        message: "errorMessage");
                  }
                  if (state is RemoveRiskSaveState) {
                    Navigator.of(context).pop();
                    show(
                        message: "removeHazarMessage",
                        flag: true,
                        title: "successTitle");
                  }
                  if (state is AddRiskSaveState) {
                    // Navigator.of(context).pop();
                    show(
                        message: "addHazarMessage",
                        flag: true,
                        computation: () {
                          Navigator.of(context).pop();
                          OnRoadCubit.get(context).changeSelectedIndex(2);
                        },
                        title: "successTitle");
                  }
                  if (state is TripCompletedState) {
                    userData = state.userData;
                    Navigator.of(context).pop();
                    show(
                        title: "successTitle",
                        flag: true,
                        message: "tripCompletedMessage");
                    _bloc.add(GetTripEvent());
                  }
                  if (state is GetSupportNumberSuccessState) {
                    var mobile = state.supportNumber;
                    Navigator.of(context).pop();
                    _callSupport(mobile);
                  }
                },
                child: BlocConsumer<RiskBloc, RiskState>(
                    bloc: _blocRisk,
                    builder: (context, state) {
                      if (state is RunRiskState) {
                        var id = 'risk${state.risk.risk_ID}';
                        markerRed = new RippleMarker(
                            visible: true,
                            markerId: MarkerId(id),
                            position: LatLng(double.parse(state.risk.lat!),
                                double.parse(state.risk.long!)),
                            ripple: true, //Ripple state
                            infoWindow: InfoWindow(
                                title: state.risk.risk_AR,
                                snippet: state.risk.risk_AR),
                            icon: bitmapDescriptorRed,
                            onTap: null,
                            consumeTapEvents: true);
                        markersRed[MarkerId(id)] = markerRed as Marker;
                        _cameraPosition = CameraPosition(
                          zoom: cameraZoom,
                          target: LatLng(double.parse(state.risk.lat!),
                              double.parse(state.risk.long!)),
                        );
                        _controller.future.then((controller) => controller
                            .animateCamera(CameraUpdate.newCameraPosition(
                                _cameraPosition)));
                      } else if (state is RunRepeatRiskState) {
                        var id = 'risk${state.risk.risk_ID}';
                        markerRed = new RippleMarker(
                            visible: true,
                            markerId: MarkerId(id),
                            position: LatLng(double.parse(state.risk.lat!),
                                double.parse(state.risk.long!)),
                            ripple: true, //Ripple state
                            infoWindow: InfoWindow(
                                title: state.risk.risk_AR,
                                snippet: state.risk.risk_AR),
                            icon: bitmapDescriptorGreen,
                            onTap: null,
                            consumeTapEvents: true);
                        markersRed[MarkerId(id)] = markerRed as Marker;
                        // _center = LatLng(double.parse(state.risk.lat), double.parse(state.risk.long));
                        _cameraPosition = CameraPosition(
                          zoom: cameraZoom,
                          target: LatLng(double.parse(state.risk.lat!),
                              double.parse(state.risk.long!)),
                        );
                        _controller.future.then((controller) => controller
                            .animateCamera(CameraUpdate.newCameraPosition(
                                _cameraPosition)));
                      } else {
                        print('currentLocation');
                        // if (currentLocation != null) {
                        //   _center = LatLng(currentLocation.latitude, currentLocation.longitude);
                        //   CameraPosition cPosition = CameraPosition(
                        //     zoom: cameraZoom,
                        //     // tilt: cameraTilt,
                        //     // bearing: cameraBearing,
                        //     target: _center,
                        //   );
                        //   _controller.future.then((controller) => controller.animateCamera(CameraUpdate.newCameraPosition(cPosition)));                    }
                      }
                      return Stack(children: <Widget>[
                        Animarker(
                          mapId: _controller.future.then(
                              (value) => value.mapId), //Grab Google Map Id
                          rippleRadius:
                              0, //[0,1.0] range, how big is the circle
                          rippleColor:
                              Colors.red, // Color of fade ripple circle
                          rippleDuration:
                              Duration(seconds: 20), //Pulse ripple duration
                          useRotation: false,
                          shouldAnimateCamera: false,
                          markers: markersRed.values.toSet(),
                          child: GoogleMap(
                            onMapCreated: _onMapCreated,
                            markers: markers.toSet(),
                            // polylines: polyline.toSet(),
                            polylines: _polylines,
                            buildingsEnabled: true,
                            initialCameraPosition: _cameraPosition,
                            indoorViewEnabled: true,
                            trafficEnabled: true,
                            mapType: _currentMapType,
                            myLocationEnabled: true,
                            tiltGesturesEnabled: true,
                            compassEnabled: false,
                            rotateGesturesEnabled: true,
                            scrollGesturesEnabled: true,
                            zoomGesturesEnabled: true,
                            zoomControlsEnabled: true,
                            gestureRecognizers: Set()
                              ..add(Factory<PanGestureRecognizer>(
                                  () => PanGestureRecognizer()))
                              ..add(Factory<ScaleGestureRecognizer>(
                                  () => ScaleGestureRecognizer()))
                              ..add(Factory<TapGestureRecognizer>(
                                  () => TapGestureRecognizer()))
                              ..add(Factory<VerticalDragGestureRecognizer>(
                                  () => VerticalDragGestureRecognizer()))
                              ..add(Factory<HorizontalDragGestureRecognizer>(
                                  () => HorizontalDragGestureRecognizer())),
                          ),
                          // Other properties
                        ),
                        TripInfo(
                          distance: shortestDistanceForDesign,
                        ),
                        Positioned(
                            top: 110,
                            left: 20,
                            right: 20,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Material(
                                  elevation: 10, // ظل
                                  shape: CircleBorder(),
                                  color: Colors.green,
                                  child: CircleAvatar(
                                    radius: 28,
                                    backgroundColor: Colors.green,
                                    child: IconButton(
                                      icon: Icon(Icons.phone,
                                          color: Colors.white, size: 40),
                                      onPressed: () async {
                                        const phoneNumber =
                                            'tel:+201026751344'; // استبدل برقم الهاتف المطلوب
                                        if (await canLaunchUrl(
                                            Uri.parse(phoneNumber))) {
                                          await launchUrl(
                                              Uri.parse(phoneNumber));
                                        } else {
                                          print('Could not launch phone call');
                                        }
                                      },
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Column(
                                  children: [
                                    Material(
                                      elevation: 10,
                                      shape: CircleBorder(),
                                      color: Colors.green,
                                      child: CircleAvatar(
                                        radius: 28,
                                        backgroundColor: Colors.green,
                                        child: IconButton(
                                          icon: Icon(Icons.location_on_outlined,
                                              color: Colors.white,
                                              size: 32), // تغيير الأيقونة
                                          onPressed: () async {
                                            if (AppConstants.plant == null) {
                                              List<LocationModel>
                                                  fromLocations = AppConstants
                                                          .currentSubTrip
                                                          ?.fromLocations ??
                                                      [];
                                              List<LocationModel> toLocations =
                                                  AppConstants.currentSubTrip
                                                          ?.toLocations ??
                                                      [];
                                              bool hasRemainingFromLocations =
                                                  fromLocations.any((loc) =>
                                                      loc.locationStatus ??
                                                      false);
                                              if (hasRemainingFromLocations &&
                                                  !isSpeak) {
                                                var result =
                                                    await sortLocationsAndGetMinDistance(
                                                        fromLocations);
                                                List<LocationModel> sortedList =
                                                    result[
                                                        'sortedLocations']; // أو result['sortedLocations'] لو استخدمت Map
                                                double minDist =
                                                    result['minDistance'];
                                                showDialog(
                                                    context: context,
                                                    builder: (context) {
                                                      return Dialog(
                                                          backgroundColor:
                                                              Color(0xFFf9f9f9),
                                                          shape: RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(15
                                                                          .r)),
                                                          child: AppConstants
                                                                      .plant !=
                                                                  null
                                                              ? Padding(
                                                                  padding: EdgeInsets.symmetric(
                                                                      horizontal:
                                                                          24.w,
                                                                      vertical:
                                                                          30.h),
                                                                  child: Text(
                                                                    AppConstants
                                                                            .plant
                                                                            ?.address ??
                                                                        "",
                                                                    style:
                                                                        TextStyle(
                                                                      fontSize:
                                                                          16.sp,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      fontFamily:
                                                                          "Almarai",
                                                                    ),
                                                                  ),
                                                                )
                                                              : DestinationsGroup(
                                                                  view: false,
                                                                  locations:
                                                                      sortedList,
                                                                  title:
                                                                      "نقاط التحميل",
                                                                  minDistance:
                                                                      minDist,
                                                                ));
                                                    });
                                              } else if (!hasRemainingFromLocations &&
                                                  !isSpeak) {
                                                var result =
                                                    await sortLocationsAndGetMinDistance(
                                                        toLocations);
                                                List<LocationModel> sortedList =
                                                    result[
                                                        'sortedLocations']; // أو result['sortedLocations'] لو استخدمت Map
                                                double minDist =
                                                    result['minDistance'];
                                                showDialog(
                                                    context: context,
                                                    builder: (context) {
                                                      return Dialog(
                                                          backgroundColor:
                                                              Color(0xFFf9f9f9),
                                                          shape: RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(15
                                                                          .r)),
                                                          child: AppConstants
                                                                      .plant !=
                                                                  null
                                                              ? Padding(
                                                                  padding: EdgeInsets.symmetric(
                                                                      horizontal:
                                                                          24.w,
                                                                      vertical:
                                                                          30.h),
                                                                  child: Text(
                                                                    AppConstants
                                                                            .plant
                                                                            ?.address ??
                                                                        "",
                                                                    style:
                                                                        TextStyle(
                                                                      fontSize:
                                                                          16.sp,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      fontFamily:
                                                                          "Almarai",
                                                                    ),
                                                                  ),
                                                                )
                                                              : DestinationsGroup(
                                                                  view: false,
                                                                  locations:
                                                                      sortedList,
                                                                  title:
                                                                      "نقاط التسليم",
                                                                  minDistance:
                                                                      minDist,
                                                                ));
                                                    });
                                              }
                                            } else {
                                              double distance =
                                                  Geolocator.distanceBetween(
                                                currentLocation!.latitude,
                                                currentLocation!.longitude,
                                                AppConstants.plant!.lat!,
                                                AppConstants.plant!.lng!,
                                              );
                                              if (distance < 4000) {
                                                showMessageDialog(
                                                    context: context,
                                                    isSucceeded: true,
                                                    message:
                                                        "تم الوصول لمصنع اسمنت اسيوط",
                                                    onPressedOk: () {
                                                      LocalDataSource
                                                          localDataSource =
                                                          LocalDataSourceImpl();
                                                      localDataSource
                                                          .clearPlantLocation();
                                                      localDataSource
                                                          .cacheFuelScreen(
                                                              FuelScreen
                                                                  .routeName);
                                                      Navigator.of(context)
                                                          .pushNamedAndRemoveUntil(
                                                              FuelScreen
                                                                  .routeName,
                                                              (Route<dynamic>
                                                                      route) =>
                                                                  false);
                                                    });
                                              } else {
                                                showMessageDialog(
                                                  context: context,
                                                  isSucceeded: false,
                                                  message:
                                                      "انت على بعد $distance من مصنع اسمنت اسيوط ",
                                                  // onPressedOk: () => Navigator.of(context).pushNamedAndRemoveUntil(FuelScreen.routeName,(Route<dynamic> route) => false),
                                                );
                                              }
                                            }
                                          },
                                          tooltip:
                                              'اضغط هنا عند الوصول', // نص يظهر عند الضغط المطول
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 6),
                                    Text(
                                      "اضغط هنا عند الوصول",
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: AppColors.redColor,
                                        fontWeight: FontWeight.w600,
                                        fontFamily: "Almarai",
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            )),
                        if (state is RunRiskState)
                          Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Align(
                                alignment: Alignment.bottomCenter,
                                child: Container(
                                    alignment: Alignment.bottomCenter,
                                    margin: EdgeInsets.symmetric(
                                      horizontal: 20.0,
                                      vertical: 20.0,
                                    ),
                                    padding: EdgeInsets.all(5),
                                    height: 150.0,
                                    width:
                                        MediaQuery.of(context).size.width - 40,
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius:
                                            BorderRadius.circular(10.0),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black54,
                                            offset: Offset(0.0, 4.0),
                                            blurRadius: 10.0,
                                          ),
                                        ]),
                                    child: Column(
                                      children: [
                                        Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              // Container(
                                              //   height: 60.0,
                                              //   width: 60.0,
                                              //   child:  Material(
                                              //       elevation: 6,
                                              //       borderRadius: BorderRadius.all(Radius.circular(50)),
                                              //       child: Icon(Icons.play_circle_outline,color:Colors.teal,size: 40,)),
                                              // ),
                                              // SizedBox(width: 6.0),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              8.0),
                                                      child: Text(
                                                        (currentLang == 'en')
                                                            ? state
                                                                .risk.risk_EN!
                                                            : state
                                                                .risk.risk_AR!,
                                                        style: TextStyle(
                                                            fontSize: 14,
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
                                                        maxLines: 4,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ),
                                                    SizedBox(height: 6.0),
                                                    Text(
                                                      '${((state.risk.distance ?? 0) / 1000).toString().substring(0, 3)} Km',
                                                      style: TextStyle(
                                                          fontSize: 16,
                                                          fontWeight:
                                                              FontWeight.w400),
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ]),
                                        OutlinedButton.icon(
                                          onPressed:
                                              removeEnable ? removeRisk : null,
                                          icon: Icon(
                                            Icons.delete,
                                            color: Colors.red,
                                          ),
                                          label: Text(
                                            //  translator.translate('removeHazar'),
                                            'removeHazar',
                                            style: TextStyle(
                                                color: Colors.red,
                                                fontFamily: "Almarai",
                                                fontWeight: FontWeight.w400),
                                          ),
                                          style: ButtonStyle(
                                            shape: MaterialStateProperty.all(
                                                RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30.0),
                                              side: BorderSide(
                                                  color: Colors.red, width: 2),
                                            )),
                                            backgroundColor:
                                                MaterialStateProperty
                                                    .resolveWith<Color>(
                                                        (states) {
                                              if (states.contains(
                                                  MaterialState.disabled)) {
                                                return Colors.grey[200]!;
                                              }
                                              return Colors.white;
                                            }),
                                            overlayColor: MaterialStateProperty
                                                .resolveWith<Color>((states) {
                                              if (states.contains(
                                                  MaterialState.pressed)) {
                                                return Colors.red;
                                              }
                                              return Colors.transparent;
                                            }),
                                          ),
                                        ),
                                      ],
                                    )),
                              ),
                              SizedBox(
                                height: 30,
                              )
                            ],
                          ),
                        if (state is RunRepeatRiskState)
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: Container(
                                alignment: Alignment.bottomCenter,
                                margin: EdgeInsets.symmetric(
                                  horizontal: 20.0,
                                  vertical: 20.0,
                                ),
                                padding: EdgeInsets.all(5),
                                height: 150.0,
                                width: MediaQuery.of(context).size.width - 40,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10.0),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black54,
                                        offset: Offset(0.0, 4.0),
                                        blurRadius: 10.0,
                                      ),
                                    ]),
                                child: Column(
                                  children: [
                                    Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          // Container(
                                          //   height: 60.0,
                                          //   width: 60.0,
                                          //   child:  Material(
                                          //       elevation: 6,
                                          //       borderRadius: BorderRadius.all(Radius.circular(50)),
                                          //       child: Icon(Icons.play_circle_outline,color:Colors.teal,size: 40,)),
                                          // ),
                                          // SizedBox(width: 6.0),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Text(
                                                    (currentLang == 'en')
                                                        ? state.risk.risk_EN!
                                                        : state.risk.risk_AR!,
                                                    style: TextStyle(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.bold),
                                                    maxLines: 4,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                SizedBox(height: 6.0),
                                                Text(
                                                  '${(state.risk.distance! / 1000).toString().substring(0, 3)} Km',
                                                  style: TextStyle(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w400),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ]),
                                    OutlinedButton.icon(
                                      onPressed:
                                          removeEnable ? removeRisk : null,
                                      icon: Icon(
                                        Icons.delete,
                                        color: Colors.red,
                                      ),
                                      label: Text(
                                        // translator.translate('removeHazar'),
                                        'removeHazar',
                                        style: TextStyle(
                                            color: Colors.red,
                                            fontFamily: "Almarai",
                                            fontWeight: FontWeight.w400),
                                      ),
                                      style: ButtonStyle(
                                        shape: MaterialStateProperty.all(
                                            RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(30.0),
                                          side: BorderSide(
                                              color: Colors.red, width: 2),
                                        )),
                                        backgroundColor: MaterialStateProperty
                                            .resolveWith<Color>((states) {
                                          if (states.contains(
                                              MaterialState.disabled)) {
                                            return Colors.grey[200]!;
                                          }
                                          return Colors.white;
                                        }),
                                        overlayColor: MaterialStateProperty
                                            .resolveWith<Color>((states) {
                                          if (states.contains(
                                              MaterialState.pressed)) {
                                            return Colors.red;
                                          }
                                          return Colors.transparent;
                                        }),
                                      ),
                                    ),
                                  ],
                                )),
                          ),
                      ]);
                    },
                    listener: (context, state) {
                      // if (state is RiskLoadingState ) loadingAlertDialog(context);
                      if (state is DoneRiskState) {
                        currentTrip = new RiskModel();
                        currentRisk();
                      }
                      if (state is DoneRepeatRiskState) {
                        newRisk = new RiskModel();
                        repeatRisk();
                      }
                    }),
              ),
            ),
          ),
          floatingActionButton: FloatingActionButton(
              highlightElevation: 20,
              tooltip: 'Current Location',
              elevation: 10,
              onPressed: setInitialLocation,
              child: Icon(Icons.gps_fixed, color: Colors.white, size: 25)),
          floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
          bottomNavigationBar: BlocConsumer<OnRoadCubit, OnRoadStates>(
            listener: (context, state) {
              if (state is ChangeSelectedIndexSuccess) {}
              if (state is UpdateStopTimerSuccess) {}
              if (state is UpdateMaintenanceTimerSuccess) {}
              // if (state is StopTimerSuccess) {
              //   OnRoadCubit.get(context).sendStopData();
              // }
              // if (state is GetStopOptionsLoading) {
              //   loadingAlertDialog(context);
              // }
              // if (state is GetStopOptionsSuccess) {
              //   Navigator.pop(context);
              // }
              if (state is SendStopDataLoading) {
                loadingAlertDialog(context);
              }
              if (state is SendStopDataFail) {
                Navigator.pop(context);
                if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
                  showMessageDialog(
                      context: context,
                      isSucceeded: false,
                      message: state.message,
                      onPressedOk: () {
                        // logOut(context);
                      });
                } else {
                  showMessageDialog(
                    context: context,
                    isSucceeded: false,
                    message: state.message,
                    onPressedOk: () => Navigator.pop(context),
                  );
                }
              }
              if (state is SendStopDataSuccess) {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              }

              // if (state is GetFuelDataLoading) {
              //   loadingAlertDialog(context);
              // }
              if (state is GetFuelDataFail) {
                Navigator.pop(context);
                if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
                  showMessageDialog(
                      context: context,
                      isSucceeded: false,
                      message: state.message,
                      onPressedOk: () {
                        // logOut(context);
                      });
                } else {
                  showMessageDialog(
                    context: context,
                    isSucceeded: false,
                    message: state.message,
                    onPressedOk: () => Navigator.pop(context),
                  );
                }
              }
              //
              // if (state is GetFuelDataSuccess) {
              //   Navigator.of(context).pop();
              // }
              if (state is SelectImagesNumberOfKilometersSuccess) {}
              if (state is SendFuelDataLoading) {
                loadingAlertDialog(context);
              }
              if (state is SendFuelDataSuccess) {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              }
              if (state is SendFuelDataFail) {
                Navigator.pop(context);
                if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
                  showMessageDialog(
                      context: context,
                      isSucceeded: false,
                      message: state.message,
                      onPressedOk: () {
                        // logOut(context);
                      });
                } else {
                  showMessageDialog(
                    context: context,
                    isSucceeded: false,
                    message: state.message,
                    onPressedOk: () => Navigator.pop(context),
                  );
                }
              }
              if (state is SendStopEndTimeLoading) {
                loadingAlertDialog(context);
              }
              if (state is SendStopEndTimeSuccess) {
                Navigator.of(context).pop();
                if (state.maintenanceFeedback == AppStrings.inMaintenance.tr()) {
                  showMessageDialog(
                    context: context,
                    isSucceeded: true,
                    message: state.maintenanceFeedback,
                  );
                } else if (state.maintenanceFeedback ==
                    AppStrings.maintenanceCompleted.tr()) {
                  showMessageDialog(
                    context: context,
                    isSucceeded: true,
                    message: state.maintenanceFeedback,
                    onPressedOk: () => Navigator.pop(context),
                  );
                } else {
                  showMessageDialog(
                      context: context,
                      isSucceeded: true,
                      message: state.maintenanceFeedback,
                      onPressedOk: () =>  Navigator.pushReplacementNamed(
                          context, PlantMaintenanceScreen.routeName),
                  );
                }
              }
              if (state is SendStopEndTimeFail) {
                Navigator.pop(context);
                if (state.message == AppStrings.sessionHasBeenExpired.tr()) {
                  showMessageDialog(
                      context: context,
                      isSucceeded: false,
                      message: state.message,
                      onPressedOk: () {
                        // logOut(context);
                      });
                } else {
                  showMessageDialog(
                    context: context,
                    isSucceeded: false,
                    message: state.message,
                    onPressedOk: () => Navigator.pop(context),
                  );
                }
              }
            },
            builder: (context, state) {
              return CurvedNavigationBar(
                key: _bottomNavigationKey,
                backgroundColor: Color(0xFFF6F6F6),
                height: 60,
                color: Colors.white,
                items: <Widget>[
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.local_gas_station,
                            size: OnRoadCubit.get(context).selectedIndex == 0
                                ? 40
                                : 30,
                            color: OnRoadCubit.get(context).selectedIndex == 0
                                ? AppColors.redColor
                                : Colors.black),
                        Text(
                          "بنزين",
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              fontFamily: "Almarai"),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.build,
                            size: OnRoadCubit.get(context).selectedIndex == 1
                                ? 40
                                : 30,
                            color: OnRoadCubit.get(context).selectedIndex == 1
                                ? AppColors.redColor
                                : Colors.black),
                        Text(
                          "عطل",
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              fontFamily: "Almarai"),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.route,
                            size: OnRoadCubit.get(context).selectedIndex == 2
                                ? 40
                                : 30,
                            color: OnRoadCubit.get(context).selectedIndex == 2
                                ? AppColors.redColor
                                : Colors.black),
                        Text(
                          "الطريق",
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              fontFamily: "Almarai"),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.warning_amber,
                            size: OnRoadCubit.get(context).selectedIndex == 3
                                ? 40
                                : 30,
                            color: OnRoadCubit.get(context).selectedIndex == 3
                                ? AppColors.redColor
                                : Colors.black),
                        Text(
                          "خطر",
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              fontFamily: "Almarai"),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.block,
                            size: OnRoadCubit.get(context).selectedIndex == 4
                                ? 40
                                : 30,
                            color: OnRoadCubit.get(context).selectedIndex == 4
                                ? AppColors.redColor
                                : Colors.black),
                        Text(
                          "توقف",
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              fontFamily: "Almarai"),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
                index: isSpeak ? 2 : OnRoadCubit.get(context).selectedIndex,
                onTap: (index) async {
                  if (isSpeak) {
                    //_bottomNavigationKey.currentState?.setPage(OnRoadCubit.get(context).selectedIndex);
                    OnRoadCubit.get(context).changeSelectedIndex(2);
                    return;
                  }
                  OnRoadCubit.get(context).changeSelectedIndex(index);
                  if (OnRoadCubit.get(context).selectedIndex == 0) {
                    OnRoadCubit.get(context).getFuelData().then((_) {
                      showDialog(
                        context: context,
                        barrierDismissible: true,
                        builder: (context) => FuelStationForm(),
                      ).then((_) {
                        OnRoadCubit.get(context).changeSelectedIndex(2);
                      });
                    });
                  } else if (OnRoadCubit.get(context).selectedIndex == 1) {
                    // change to maintenance
                    OnRoadCubit.get(context).getMaintenanceData().then((_) {
                      showDialog(
                        context: context,
                        barrierDismissible: true,
                        builder: (context) => MaintenanceDialog(),
                      ).then((_) {
                        OnRoadCubit.get(context).changeSelectedIndex(2);
                      });
                    });
                  } else if (OnRoadCubit.get(context).selectedIndex == 3) {
                    addNewRisk();
                  } else if (OnRoadCubit.get(context).selectedIndex == 4) {
                    await OnRoadCubit.get(context).getStopOptions();
                    showDialog(
                      context: context,
                      barrierDismissible: true,
                      builder: (context) => StopDialog(),
                    ).then((_) {
                      OnRoadCubit.get(context).changeSelectedIndex(2);
                    });
                  }
                },
              );
            },
          )),
    );
  }

  _addPolyLine(riskID) {
    PolylineId id = PolylineId(riskID);
    Polyline newPolyline = Polyline(
        polylineId: id,
        color: Colors.orange,
        width: 4,
        points: polylineCoordinates);
    polylines[id] = newPolyline;
    Polyline? currentRisk = polylines[PolylineId(riskID)];
    polyline.add(currentRisk!);
  }

  _getPolyline(
      {originLatitude,
      originLongitude,
      destLatitude,
      destLongitude,
      riskID}) async {
    polylineCoordinates.clear();
    try {
      PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
          googleApiKey: googleAPIKey,
          request: PolylineRequest(
            origin: PointLatLng(originLatitude, originLongitude),
            destination: PointLatLng(destLatitude, destLongitude),
            mode: TravelMode.driving,
          ));
      if (result.points.isNotEmpty) {
        for (var point in result.points) {
          polylineCoordinates.add(LatLng(point.latitude, point.longitude));
        }
      }
      _addPolyLine(riskID);
    } catch (e) {}
  }
}
