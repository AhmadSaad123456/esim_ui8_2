import 'dart:ui'; // For PlatformDispatcher
import 'package:esim_ui8/views/sign_up/sign_up_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  /// Catch Flutter framework errors
  FlutterError.onError = (FlutterErrorDetails details) {
    FlutterError.dumpErrorToConsole(details);
    debugPrint('❌ Flutter Framework Error: ${details.exceptionAsString()}');
    debugPrintStack(stackTrace: details.stack);
  };

  /// Catch unhandled errors from native / Dart zones
  PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
    debugPrint('❌ Unhandled Error: $error');
    debugPrint('Stack trace:\n$stack');
    return true; // prevent crash
  };

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      child: const MyMaterialApp(), // 👈 required child
    );
  }
}

class MyMaterialApp extends StatelessWidget {
  const MyMaterialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Esim UI8',
      debugShowCheckedModeBanner: false,
      home: const SignUpPage(),
    );
  }
}
