import 'package:flutter/cupertino.dart';
import 'package:islami_app_hti_sat/features/main_layout/main_layout.dart';
import 'package:islami_app_hti_sat/features/onboarding/onboarding.dart';
import 'package:islami_app_hti_sat/features/spalsh/spalsh.dart';
import 'package:islami_app_hti_sat/features/sura_details/sura_details.dart';

class RoutesManager{
  static const String splash = "/splash";
  static const String onBoarding = "/onBoarding";
  static const String mainLayout = "/mainLayout";
  static const String suraDetails = "/suraDetails";

 static  Map<String, WidgetBuilder> routes = {
    splash : (_)=> SplashScreen(),
    onBoarding : (_)=> Onboarding(),
   mainLayout : (_)=> MainLayout(),
   suraDetails : (_)=> SuraDetails(),
  };
}