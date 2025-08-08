import 'package:flutter/material.dart';
import 'app_core.dart';
import 'flavors.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  F.appFlavor = Flavor.prod;  // تعيين فليفر الإنتاج

  await initializeAppCore();

  runApp(const MyApp());
}