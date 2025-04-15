import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:uuid/uuid.dart';

class DeviceInfoService {
  final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();

  Future<Map<String, String>> getDeviceInfo() async {
    final deviceId=Uuid().v4();
    if (Platform.isAndroid) {
      final androidInfo = await _deviceInfo.androidInfo;
      return {
        'deviceId': deviceId?? '',
        'version': androidInfo.version.release ?? '',
        'platform': 'Android',
        'model': androidInfo.model,
        'brand': androidInfo.brand,
        'manufacturer': androidInfo.manufacturer,
        'androidId': androidInfo.id,
      };
    } else if (Platform.isIOS) {
      final iosInfo = await _deviceInfo.iosInfo;
      return {
        'deviceId': deviceId?? '',
        'version': iosInfo.systemVersion ?? '',
        'platform': 'iOS',
        'model': iosInfo.utsname.machine,
        'systemName': iosInfo.systemName,
        'systemVersion': iosInfo.systemVersion,
      };
    } else {
      return {'device': 'unknown', 'version': 'unknown', 'deviceId': deviceId?? ''};
    }
  }
}
