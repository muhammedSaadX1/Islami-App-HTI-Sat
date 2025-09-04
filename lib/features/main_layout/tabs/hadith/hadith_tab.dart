import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islami_app_hti_sat/core/resources/assets_manager.dart';
import 'package:islami_app_hti_sat/features/main_layout/tabs/hadith/hadith_item.dart';

class HadithTab extends StatelessWidget {
  const HadithTab({super.key});

  @override
  Widget build(BuildContext context) {
    List<int> generatedArray = List.generate(10, (item)=>item) ;
    print(generatedArray);
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.fill,
            image: AssetImage(ImageAssets.hadithTabBgImage))
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset(ImageAssets.islamiLogo),
          CarouselSlider(
            options: CarouselOptions(
              height: MediaQuery.sizeOf(context).height * 0.6,
            autoPlay: true,
              viewportFraction: 0.8,
              enlargeCenterPage: true,
              enlargeFactor: 0.2
            ),
            items: List.generate(50, (index)=>index+1).map((index)=> HadithItem(index: index)).toList(),
          )
        ],
      ),
    );

  }
}
