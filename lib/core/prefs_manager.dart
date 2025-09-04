import 'package:islami_app_hti_sat/core/resources/constant_manager.dart';
import 'package:islami_app_hti_sat/models/sura_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefsManager {
  static Future<void>addSuraIndex(String suraIndex) async {

    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> mostRecentSurasIndex =
        prefs.getStringList(CacheConstant.mostRecentSurasKey) ?? [];
    if(mostRecentSurasIndex.contains(suraIndex)){
      mostRecentSurasIndex.remove(suraIndex);
    }
    mostRecentSurasIndex.add(suraIndex);
    prefs.setStringList(CacheConstant.mostRecentSurasKey, mostRecentSurasIndex);
  }


  static Future<List<SuraModel>>getMostRecentSuras() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    List<SuraModel> mostRecentSuras = [];
    List<String> mostRecentSurasIndex = prefs.getStringList(
        CacheConstant.mostRecentSurasKey) ?? [];

    for (int i = 0; i < mostRecentSurasIndex.length; i++) {
      int index = int.parse(mostRecentSurasIndex[i]);
      mostRecentSuras.add(SuraModel.suras[index-1]);
    }
    return mostRecentSuras.reversed.toList();
  }
}
