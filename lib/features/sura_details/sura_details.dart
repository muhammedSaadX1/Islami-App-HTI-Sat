import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app_hti_sat/core/resources/assets_manager.dart';
import 'package:islami_app_hti_sat/core/resources/colors_manager.dart';
import 'package:islami_app_hti_sat/models/sura_model.dart';

class SuraDetails extends StatefulWidget {
   SuraDetails({super.key});

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
   String suraContent = "";

  @override
  Widget build(BuildContext context) {
    SuraModel arguments = ModalRoute.of(context)?.settings.arguments as SuraModel;

 loadSuraContent(arguments.suraIndex); /// blocking 2 mins

    return Scaffold(
        appBar: AppBar(
      title: Text(arguments.suraNameEn),
    ),

    body: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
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
              Text(arguments.suraNameAr, style: TextStyle(color: ColorsManager.gold, fontSize: 18, fontWeight: FontWeight.w500),),

            ],
          ),
          Expanded(child: suraContent.isEmpty ? Center(child: CircularProgressIndicator(color: ColorsManager.gold,),):
          Text(suraContent, style: TextStyle(fontSize: 16, color: ColorsManager.gold, fontWeight: FontWeight.w400),)
          )

        ],
      ),
    ),);
  }

  int add(int n1, int n2){
    return n1 + n2;
  }

  void loadSuraContent(String suraIndex) async{
    String filePath = "assets/files/suras/$suraIndex.txt";
   String fileContent =  await rootBundle.loadString(filePath); // 2 mins

List<String> suraLines  = fileContent.split("\n");
    setState(() {

    });

  }
}
