import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:fms/core/constants/app_constants.dart';


loadEnvFile(String path) async {
  DotEnv instance = DotEnv();
  await instance.load(fileName: path);
  AppConstants.env=instance.env;
}