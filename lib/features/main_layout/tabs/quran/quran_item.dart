import 'package:flutter/material.dart';
import 'package:islami_app_hti_sat/core/resources/assets_manager.dart';
import 'package:islami_app_hti_sat/core/resources/colors_manager.dart';
import 'package:islami_app_hti_sat/core/resources/constant_manager.dart';
import 'package:islami_app_hti_sat/core/routes_manager.dart';
import 'package:islami_app_hti_sat/models/sura_model.dart';

class QuranItem extends StatelessWidget {
  const QuranItem({super.key, required this.suraModel});
  final SuraModel suraModel;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, RoutesManager.suraDetails, arguments: suraModel);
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
