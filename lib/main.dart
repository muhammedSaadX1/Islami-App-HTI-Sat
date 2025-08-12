import 'package:flutter/material.dart';
import 'package:islami_app_hti_sat/config/theme/theme_manager.dart';
import 'package:islami_app_hti_sat/core/resources/colors_manager.dart';
import 'package:islami_app_hti_sat/core/routes_manager.dart';
import 'package:islami_app_hti_sat/features/spalsh/spalsh.dart';

void main() {
  runApp(const IslamiApp());
}

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeManager.light,
      themeMode: ThemeMode.light,

      debugShowCheckedModeBanner: false,
      routes: RoutesManager.routes,
      initialRoute: RoutesManager.mainLayout,
    );
  }
}
