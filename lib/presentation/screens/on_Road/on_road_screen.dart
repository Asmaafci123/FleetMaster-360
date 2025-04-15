// import 'dart:async';
//
// import 'package:flutter/foundation.dart';
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_animarker/core/ripple_marker.dart';
// import 'package:flutter_animarker/widgets/animarker.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:fms/logic/on_road/on_road_state.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import '../../../core/constants/keys.dart';
// import '../../../core/services/location/location.dart';
// import '../../../data/models/risk_model/risk_model_and_solutions.dart';
// import '../../../injection_container.dart';
// import '../../../logic/on_road/on_road_cubit.dart';
// import 'package:flutter_polyline_points/flutter_polyline_points.dart';
//
// class OnRoadScreen extends StatefulWidget {
//   static const routeName = 'OnRoadScreen';
//   const OnRoadScreen({super.key});
//
//   @override
//   State<OnRoadScreen> createState() => _OnRoadScreenState();
// }
//
// class _OnRoadScreenState extends State<OnRoadScreen> {
//   StreamSubscription<Position>? positionStream;
//   Position? myCurrentPosition;
//   Completer<GoogleMapController> _controller = Completer();
//   GoogleMapController? mapController;
//   final markersRed = <MarkerId, Marker>{};
//   Set<Marker> markers = <Marker>{};
//   LatLng _center = LatLng(0.5937, 0.9629);
//   List<RiskModel> validRisks = [];
//   List<RiskModel> runRisks = [];
//   List<LatLng> polylineCoordinates = [];
//   PolylinePoints polylinePoints = PolylinePoints();
//   Set<Polyline> polyline = <Polyline>{};
//   Map<PolylineId, Polyline> polylines = {};
//   RiskModel? currentTrip;
//   bool isFirstTime = false;
//   CameraPosition _cameraPosition =
//       CameraPosition(zoom: 15, target: LatLng(0.5937, 0.9629));
//   RippleMarker? markerRed;
//   BitmapDescriptor? bitmapDescriptorRed;
//   BitmapDescriptor? bitmapDescriptorGreen;
//   BitmapDescriptor? bitmapDescriptorBlue;
//   List<RiskModel> repeatRisks = [];
//   final double cameraZoom = 15;
//   final double cameraTilt = 80;
//   final double cameraBearing = 30;
//   final double cameraZoomIn = 15;
//
//   @override
//   void initState() {
//     setSourceAndDestinationIcons();
//     getMyCurrentLocation();
//     super.initState();
//   }
//
//   @override
//   void dispose() {
//     positionStream?.cancel();
//     super.dispose();
//   }
//
//   Future<void> getMyCurrentLocation() async {
//     await LocationService().getCurrentLocation();
//     myCurrentPosition =
//         await Geolocator.getLastKnownPosition().whenComplete(() {
//       setState(() {
//         showNearbyRisks();
//         _updateMarkers();
//       });
//     });
//   }
//
//   void _onMapCreated(GoogleMapController controller) {
//     _controller.complete(controller);
//     positionStream = Geolocator.getPositionStream(
//             locationSettings: LocationSettings(distanceFilter: 500))
//         .listen((Position position) {
//       myCurrentPosition = position;
//       _updateMarkers();
//       _center = LatLng(
//           myCurrentPosition?.latitude ?? 0, myCurrentPosition?.longitude ?? 0);
//       var pinPosition = LatLng(
//           myCurrentPosition?.latitude ?? 0, myCurrentPosition?.longitude ?? 0);
//     });
//   }
//
//   List<RiskModel> allRisks = [
//     RiskModel(
//         riskId: "1",
//         riskEn: "Risk 1",
//         riskAr: "خطر 1",
//         lat: "27.201684003440754",
//         long: "31.010839850388884",
//         done: 0,
//         riskLevel: "1",
//         active: null,
//         comment: "",
//         distance: 0),
//     // RiskModel(riskId: "2", riskDescriptionEnglish: "Risk 2", riskDescriptionArabic: "خطر 2", lat:"27.168067200933788" , long: " 31.17792170235203", done:0,distance: 0),
//     // RiskModel(riskId: "3", riskDescriptionEnglish: "Risk 3", riskDescriptionArabic: "خطر 3", lat:"27.188691641920922" , long: "31.1015127276236", done:0,distance: 0),
//   ];
//
//   setSourceAndDestinationIcons() async {
//     bitmapDescriptorRed = await BitmapDescriptor.fromAssetImage(
//       ImageConfiguration(devicePixelRatio: 1.0, size: Size(1.w, 1.h)),
//       'assets/images/red-flag.png',
//     );
//     bitmapDescriptorGreen = await BitmapDescriptor.fromAssetImage(
//       ImageConfiguration(devicePixelRatio: 1.0, size: Size(1.w, 1.h)),
//       'assets/images/green-flag.png',
//
//     );
//   }
//
//   void setInitialLocation() async {
//     print("setInitialLocation");
//     myCurrentPosition = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.best);
//     if (myCurrentPosition != null) {
//       _center = LatLng(
//           myCurrentPosition?.latitude ?? 0, myCurrentPosition?.longitude ?? 0);
//       _cameraPosition = CameraPosition(
//         zoom: cameraZoom,
//         target: LatLng(myCurrentPosition?.latitude ?? 0,
//             myCurrentPosition?.longitude ?? 0),
//       );
//       CameraUpdate update = CameraUpdate.newCameraPosition(_cameraPosition);
//       // mapController?.moveCamera(update);
//       // _cameraPosition = CameraPosition(
//       //   zoom: 15,
//       //   target: _center,
//       // );
//       final GoogleMapController controller = await _controller.future;
//       controller.animateCamera(update);
//     }
//   }
//
//   currentRisk() {
//     validRisks.sort((a, b) => a.distance.compareTo(b.distance));
//     if (runRisks.isNotEmpty) {
//       Future.delayed(const Duration(seconds: 10), () {
//         print("111111111111111111111");
//         print(runRisks.first);
//         print("111111111111111111111");
//         if (runRisks.isNotEmpty) {
//           runRisk(runRisks.first);
//         }
//       });
//     }
//   }
//
//   calculateRisks() {
//     // runRisks
//     if (currentTrip?.riskId == null && runRisks.isEmpty) {
//       isFirstTime = true;
//     }
//     for (var element in validRisks) {
//       final exitRisk = runRisks.indexWhere((el) => el.riskId == element.riskId);
//       print(exitRisk);
//       if (exitRisk != -1 && currentTrip?.riskId != element.riskId) {
//         runRisks[exitRisk] = element;
//       }
//       if (exitRisk == -1) {
//         runRisks.add(element);
//         final Marker marker = Marker(
//           markerId: MarkerId(element.riskId.toString()),
//           position:
//               LatLng(double.parse(element.lat), double.parse(element.long)),
//           consumeTapEvents: true,
//           icon: bitmapDescriptorRed!,
//           onTap: null,
//         );
//         markers.add(marker);
//       }
//     }
//     if (currentTrip?.riskId == null && isFirstTime) {
//       currentRisk();
//     }
//   }
//
//   _addPolyLine(riskID) {
//     PolylineId id = PolylineId(riskID);
//     Polyline newPolyline = Polyline(
//         polylineId: id,
//         color: Colors.orange,
//         width: 4,
//         points: polylineCoordinates);
//     polylines[id] = newPolyline;
//     print(polylines);
//     Polyline? currentRisk = polylines[PolylineId(riskID)];
//     polyline.add(currentRisk!);
//   }
//
//   _getPolyline(
//       {originLatitude,
//       originLongitude,
//       destLatitude,
//       destLongitude,
//       riskID}) async {
//     polylineCoordinates.clear();
//     try {
//       PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
//           googleApiKey: googleAPIKey,
//           request: PolylineRequest(
//             origin: PointLatLng(originLatitude, originLongitude),
//             location_model: PointLatLng(destLatitude, destLongitude),
//             mode: TravelMode.driving,
//             wayPoints: [PolylineWayPoint(location: "Sabo, Yaba Lagos Nigeria")],
//           ));
//
//       if (result.points.isNotEmpty) {
//         for (var point in result.points) {
//           polylineCoordinates.add(LatLng(point.latitude, point.longitude));
//         }
//       }
//       _addPolyLine(riskID);
//     } catch (e) {}
//   }
//
//   void runRisk(RiskModel risk) async {
//     await _getPolyline(
//         originLatitude: myCurrentPosition?.latitude,
//         originLongitude: myCurrentPosition?.longitude,
//         destLatitude: double.parse(risk.lat),
//         destLongitude: double.parse(risk.long),
//         riskID: risk.riskId.toString());
//     currentTrip = risk;
//     Future.delayed(const Duration(seconds: 20), () async {
//       runRisks.removeWhere((elRisk) => elRisk.riskId == risk.riskId);
//       markers.removeWhere((el) => el.markerId.value == risk.riskId.toString());
//       print("run Risk" * 10);
//      // setInitialLocation();
//       markerRed = RippleMarker(
//           // visible: false,
//           markerId: MarkerId(risk.riskId!),
//           position: LatLng(double.parse(risk.lat), double.parse(risk.long)),
//           ripple: false, //Ripple state
//           infoWindow: InfoWindow(
//               title: risk.riskAr,
//               snippet: risk.riskAr),
//           onTap: null,
//           icon: bitmapDescriptorGreen,
//           consumeTapEvents: true);
//       markersRed[MarkerId(risk.riskId!)] = markerRed!;
//       print("1111111111111111111113333333333333333333333333333333");
//       print(markersRed[MarkerId('1')]?.icon.toJson());
//       print("1111111111111111111113333333333333333333333333333333");
//       repeatRisks.add(risk);
//       polyline.removeWhere(
//           (element) => element.polylineId.value == risk.riskId.toString());
//       setState(() {});
//     });
//   }
//
//   void showNearbyRisks() {
//     for (var risk in allRisks) {
//       final distance = Geolocator.distanceBetween(
//         myCurrentPosition?.latitude ?? 0,
//         myCurrentPosition?.longitude ?? 0,
//         double.parse(risk.lat),
//         double.parse(risk.long),
//       );
//       print(distance);
//       if (distance <= 4490009) {
//         final Marker marker = Marker(
//             markerId: MarkerId(risk.riskId!),
//             position: LatLng(double.parse(risk.lat), double.parse(risk.long)),
//             infoWindow: InfoWindow(title: risk.riskAr),
//             icon: bitmapDescriptorRed!);
//         final updatedRisk = risk.copyWith(distance: distance, done: 0);
//         validRisks.add(updatedRisk);
//         markers.add(marker);
//         print(markers);
//         calculateRisks();
//       }
//     }
//   }
//
//   void _updateMarkers() {
//     if (myCurrentPosition == null) return;
//     markers.clear();
//     for (var risk in allRisks) {
//       final distance = Geolocator.distanceBetween(
//         myCurrentPosition?.latitude ?? 0,
//         myCurrentPosition?.longitude ?? 0,
//         double.parse(risk.lat),
//         double.parse(risk.long),
//       );
//       if (distance <= 4490009) {
//         final Marker marker = Marker(
//           markerId: MarkerId(risk.riskId!),
//           position: LatLng(double.parse(risk.lat), double.parse(risk.long)),
//           icon: bitmapDescriptorRed!,
//           infoWindow: InfoWindow(title: risk.riskAr),
//         );
//         markers.add(marker);
//       }
//     }
//     setState(() {});
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => sl<OnRoadCubit>()..getAllRisks(),
//       child: BlocConsumer<OnRoadCubit, OnRoadStates>(
//         listener: (context, state) {
//           if (state is GetAllRisksSuccess) {}
//         },
//         builder: (context, state) {
//           var _cubit = OnRoadCubit.get(context);
//           return Scaffold(
//             body: myCurrentPosition != null
//                 ? Animarker(
//                     curve: Curves.bounceOut,
//                     mapId: _controller.future.then((value) => value.mapId),
//                     rippleRadius: 0.5,
//                     rippleColor: Colors.red, // Color of fade ripple circle
//                     rippleDuration:
//                         Duration(seconds: 20), //Pulse ripple duration
//                     useRotation: false,
//                     shouldAnimateCamera: false,
//                     markers: markersRed.values.toSet(),
//                     child: GoogleMap(
//                       mapType: MapType.normal,
//                       markers: markers.toSet(),
//                       myLocationButtonEnabled: true,
//                       zoomControlsEnabled: false,
//                       myLocationEnabled: true,
//                       buildingsEnabled: true,
//                       indoorViewEnabled: true,
//                       trafficEnabled: true,
//                       tiltGesturesEnabled: true,
//                       onMapCreated: _onMapCreated,
//                       compassEnabled: true,
//                       rotateGesturesEnabled: true,
//                       scrollGesturesEnabled: true,
//                       zoomGesturesEnabled: true,
//                       gestureRecognizers: Set()
//                         ..add(Factory<PanGestureRecognizer>(
//                             () => PanGestureRecognizer()))
//                         ..add(Factory<ScaleGestureRecognizer>(
//                             () => ScaleGestureRecognizer()))
//                         ..add(Factory<TapGestureRecognizer>(
//                             () => TapGestureRecognizer()))
//                         ..add(Factory<VerticalDragGestureRecognizer>(
//                             () => VerticalDragGestureRecognizer()))
//                         ..add(Factory<HorizontalDragGestureRecognizer>(
//                             () => HorizontalDragGestureRecognizer())),
//                       initialCameraPosition: CameraPosition(
//                         target: LatLng(myCurrentPosition?.latitude ?? 0,
//                             myCurrentPosition?.longitude ?? 0),
//                         zoom: 10.0,
//                       ),
//                     ),
//                   )
//                 : CircularProgressIndicator(),
//           );
//         },
//       ),
//     );
//   }
// }
