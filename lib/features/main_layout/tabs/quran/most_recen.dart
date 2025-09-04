import 'package:flutter/material.dart';
import 'package:islami_app_hti_sat/core/prefs_manager.dart';
import 'package:islami_app_hti_sat/core/resources/colors_manager.dart';
import 'package:islami_app_hti_sat/features/main_layout/tabs/quran/most_recent_item.dart';
import 'package:islami_app_hti_sat/models/sura_model.dart';

class MostRecent extends StatefulWidget {
  const MostRecent({super.key});

  @override
  State<MostRecent> createState() => MostRecentState();
}

class MostRecentState extends State<MostRecent> {
  List<SuraModel> mostRecentSuras = [];

  fetchMostRecentSuras() async {
    mostRecentSuras = await PrefsManager.getMostRecentSuras();
    setState(() {

    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchMostRecentSuras();
  }

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: mostRecentSuras.isEmpty ?false : true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start ,
        children: [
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
            height: MediaQuery
                .sizeOf(context)
                .height * 0.18,
            child: ListView.separated(
              separatorBuilder: (context, index) => SizedBox(width: 4),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) =>
                  MostRecentItem(sura: mostRecentSuras[index],),
              itemCount: mostRecentSuras.length,
            ),
          ),
        ],
      ),
    );
  }
}
