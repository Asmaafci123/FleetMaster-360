import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';

class DeviceInfoService {
  final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();

  Future<Map<String, String>> getDeviceInfo() async {
    if (Platform.isAndroid) {
      final androidInfo = await _deviceInfo.androidInfo;
      return {
        'device': androidInfo.model ?? '',
        'version': androidInfo.version.release ?? '',
        'deviceId': androidInfo.id ?? '',
      };
    } else if (Platform.isIOS) {
      final iosInfo = await _deviceInfo.iosInfo;
      return {
        'device': iosInfo.utsname.machine ?? '',
        'version': iosInfo.systemVersion ?? '',
        'deviceId': iosInfo.identifierForVendor ?? '',
      };
    } else {
      return {'device': 'unknown', 'version': 'unknown', 'deviceId': 'unknown'};
    }
  }
}
