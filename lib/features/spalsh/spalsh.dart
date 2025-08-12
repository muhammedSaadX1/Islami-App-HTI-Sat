import 'package:flutter/material.dart';
import 'package:islami_app_hti_sat/core/resources/assets_manager.dart';
import 'package:islami_app_hti_sat/core/resources/colors_manager.dart';
import 'package:islami_app_hti_sat/core/routes_manager.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _navigate();
  }

  void _navigate() {
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, RoutesManager.onBoarding);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(flex: 4),
            Image.asset(ImageAssets.splashLogo),
            Spacer(flex: 2),
            Image.asset(ImageAssets.branding),
          ],
        ),
      ),
    );
  }
}
