import 'package:e_commerce_app/my_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

void main() {
  // ESure that widget binding is intialized
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  //  flutter native spash sceen
  // dart run flutter_native_splash:create --path=splash.yaml

  // portrait up the device
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(const MyApp());
}
