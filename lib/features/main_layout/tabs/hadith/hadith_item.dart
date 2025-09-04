import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app_hti_sat/core/resources/assets_manager.dart';
import 'package:islami_app_hti_sat/core/resources/colors_manager.dart';
import 'package:islami_app_hti_sat/models/hadith_model.dart';

class HadithItem extends StatefulWidget {
  HadithItem({super.key, required this.index});

  int index;

  @override
  State<HadithItem> createState() => _HadithItemState();
}

class _HadithItemState extends State<HadithItem> {
  HadithModel? hadithModel;

  @override
  Widget build(BuildContext context) {
    if(hadithModel == null) loadHadithContent(widget.index);

    return Container(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        image: DecorationImage(
            image: AssetImage(ImageAssets.hadithCardBgImage,)),
        color: ColorsManager.gold,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center
        ,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    ImageAssets.suraDetailsPatternLeft,
                    color: Colors.black,
                  ),
                  Image.asset(
                    ImageAssets.suraDetailsPatternRight,
                    color: Colors.black,
                  ),
                ],
              ),
              Text(
                hadithModel?.title ?? "",
                style: TextStyle(
                  fontSize: 18,
                  color: ColorsManager.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          Expanded(
            child:
                hadithModel == null
                    ? Center(
                      child: CircularProgressIndicator(
                        color: ColorsManager.black,
                      ),
                    )
                    : SingleChildScrollView(
                      child: Text(
                                        textDirection: TextDirection.rtl,
                        textAlign: TextAlign.center,
                        hadithModel!.content,
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                          fontSize: 16,
                        ),
                      ),
                    ),
          ),
          Image.asset(ImageAssets.hadithCardBottomImage)
        ],
      ),
    );
  }

  void loadHadithContent(int index) async {
    String filePath = "assets/files/hadith/h$index.txt";
    String fileContent = await rootBundle.loadString(filePath);
    List<String> hadithLines = fileContent.trim().split("\n");
    String title = hadithLines[0];
    hadithLines.removeAt(0);
    String content = hadithLines.join();
    hadithModel = HadithModel(title: title, content: content);
    setState(() {

    });


  }
}
