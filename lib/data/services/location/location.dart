import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class LocationService {
  Future<void> checkPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permissions are denied.');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      await openAppSettings();
      throw Exception('Location permission permanently denied. Please enable it from settings.');
    }

    if (permission == LocationPermission.whileInUse) {
      final bgPermission = await Permission.locationAlways.request();
      if (bgPermission.isDenied || bgPermission.isPermanentlyDenied) {
        await openAppSettings();
        throw Exception('Background location permission denied. Please enable it from settings.');
      }
    }
  }

  Future<Position> getCurrentLocation() async {
    await checkPermission();
    return await Geolocator.getCurrentPosition();
  }

  double getDistance(Position currentLocation, Position destinationLocation) {
    return Geolocator.distanceBetween(
        currentLocation.latitude,
        currentLocation.longitude,
        destinationLocation.latitude,
        destinationLocation.longitude);
  }

  StreamSubscription<Position> subscribeEvent(
      Function(Position p)? event, int distance) {
    LocationSettings locationSettings = LocationSettings(
      distanceFilter: distance,
    );
    StreamSubscription<Position> positionStream =
    Geolocator.getPositionStream(locationSettings: locationSettings)
        .listen((Position position) {
      if (event != null) {
        event.call(position);
      }
    });
    return positionStream;
  }
}
