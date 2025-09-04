import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app_hti_sat/core/resources/assets_manager.dart';
import 'package:islami_app_hti_sat/core/resources/colors_manager.dart';
import 'package:islami_app_hti_sat/features/main_layout/tabs/quran/quran_item.dart';
import 'package:islami_app_hti_sat/models/sura_model.dart';

class SuraDetails extends StatefulWidget {
  SuraDetails({super.key});

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
  String suraContent = "";
  late SuraDetailsArgs arguments;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print('Ana da5al le init state');
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    arguments.mostRecentKey.currentState!.fetchMostRecentSuras();
  }

  @override
  Widget build(BuildContext context) {
    arguments =
        ModalRoute.of(context)?.settings.arguments as SuraDetailsArgs;

 if(suraContent.isEmpty) loadSuraContent(arguments.suraModel.suraIndex);

    /// blocking 2 mins

    return Scaffold(
      appBar: AppBar(title: Text(arguments.suraModel.suraNameEn)),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(ImageAssets.suraDetailsPatternLeft),
                    Image.asset(ImageAssets.suraDetailsPatternRight),
                  ],
                ),
                Text(
                  arguments.suraModel.suraNameAr,
                  style: TextStyle(
                    color: ColorsManager.gold,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            Expanded(
              child:
                  suraContent.isEmpty
                      ? Center(
                        child: CircularProgressIndicator(
                          color: ColorsManager.gold,
                        ),
                      )
                      : SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            suraContent,
                            textAlign: TextAlign.center,
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              fontSize: 16,
                              color: ColorsManager.gold,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
            ),
          ],
        ),
      ),
    );
  }

  int add(int n1, int n2) {
    return n1 + n2;
  }

  void loadSuraContent(String suraIndex) async {
    String filePath = "assets/files/suras/$suraIndex.txt";
    String fileContent = await rootBundle.loadString(filePath); // 2 mins

    List<String> suraVerses = fileContent.trim().split("\n");
    for (int i = 0; i < suraVerses.length; i++) {
      suraVerses[i] += "[${i + 1}]";
    }
    suraContent = suraVerses.join();
    setState(() {});
  }
}
