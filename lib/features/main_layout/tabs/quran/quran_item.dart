import 'package:flutter/material.dart';
import 'package:islami_app_hti_sat/core/prefs_manager.dart';
import 'package:islami_app_hti_sat/core/resources/assets_manager.dart';
import 'package:islami_app_hti_sat/core/resources/colors_manager.dart';
import 'package:islami_app_hti_sat/core/resources/constant_manager.dart';
import 'package:islami_app_hti_sat/core/routes_manager.dart';
import 'package:islami_app_hti_sat/features/main_layout/tabs/quran/most_recen.dart';
import 'package:islami_app_hti_sat/models/sura_model.dart';

class QuranItem extends StatelessWidget {
  const QuranItem({super.key, required this.suraModel, required this.mostRecentKey});
  final SuraModel suraModel;
  final GlobalKey<MostRecentState> mostRecentKey;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
         PrefsManager.addSuraIndex(suraModel.suraIndex);
        Navigator.pushNamed(context, RoutesManager.suraDetails, arguments: SuraDetailsArgs(suraModel: suraModel, mostRecentKey: mostRecentKey));
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(ImageAssets.suraNumBg),
                Text(
                  suraModel.suraIndex,
                  style: TextStyle(
                    color: ColorsManager.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(width: 18,),
            Column(
              children: [
                Text(
                 suraModel.suraNameEn,
                  style: TextStyle(
                    color: ColorsManager.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  suraModel.versesNum,
                  style: TextStyle(
                    color: ColorsManager.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Spacer(

            ),
            Text(
              suraModel.suraNameAr,
              style: TextStyle(
                color: ColorsManager.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

          ],
        ),
      ),
    );
  }

}


class SuraDetailsArgs{
  SuraModel suraModel;
  GlobalKey<MostRecentState> mostRecentKey;

  SuraDetailsArgs({required this.suraModel, required this.mostRecentKey});

}