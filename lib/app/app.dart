import 'package:flutter/material.dart';
import 'routes.dart';
import 'themes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Flutter App',
      debugShowCheckedModeBanner: false,

      // Define the theme (you can customize themes.dart)
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      themeMode: ThemeMode.system, // or ThemeMode.light / ThemeMode.dark

      // Define initial route and route map
      initialRoute: '/',
      routes: appRoutes,
    );
  }
}
