import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:islami_app_hti_sat/core/resources/assets_manager.dart';
import 'package:islami_app_hti_sat/core/resources/colors_manager.dart';
import 'package:islami_app_hti_sat/features/main_layout/tabs/quran/most_recent_widget.dart';
import 'package:islami_app_hti_sat/features/main_layout/tabs/quran/quran_item.dart';
import 'package:islami_app_hti_sat/models/sura_model.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<SuraModel> filteredList = SuraModel.suras;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
        height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.fill,
          image: AssetImage(ImageAssets.quranTabImage),
        ),
      ),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [ColorsManager.black, ColorsManager.black.withOpacity(0.6)],
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(ImageAssets.islamiLogo),
              TextField(
                onChanged: (searchKey) {
                  filterSurasList(searchKey);
                },
                style: TextStyle(color: ColorsManager.ofWhite, fontSize: 14),
                decoration: InputDecoration(
                  prefixIcon: ImageIcon(AssetImage(IconAssets.quran)),
                  labelText: "Sura name",
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Most Recently",
                style: TextStyle(
                  color: ColorsManager.ofWhite,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              SizedBox(height: MediaQuery.sizeOf(context).height * 0.01),
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.18,
                child: ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(width: 4),
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => MostRecentWidget(),
                  itemCount: 6,
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Suras List",
                style: TextStyle(
                  color: ColorsManager.ofWhite,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 10),
              ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                separatorBuilder:
                    (context, index) => Container(
                      margin: EdgeInsets.symmetric(horizontal: 20),
                      color: ColorsManager.white,
                      width: double.infinity,
                      height: 1,
                    ),
                itemBuilder: (context, index) {

                  return QuranItem(suraModel: filteredList[index]);
                },
                itemCount: filteredList.length,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void filterSurasList(String searchKey) {
    filteredList =
        SuraModel.suras
            .where(
              (sura) =>
                  sura.suraNameEn.toLowerCase().contains(searchKey) ||
                  sura.suraNameAr.contains(searchKey),
            )
            .toList();
    print(filteredList.length);
    setState(() {});
  }
}
