import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/utils/app_styles.dart';
import 'package:islami_app/utils/colors_app.dart';
import 'package:islami_app/home/model/hadeth_model.dart';
import 'package:islami_app/home/tabs/hadeth/hadeth_details.dart';

class HadethTab extends StatefulWidget {
  @override
  State<HadethTab> createState() => _HadethTabState();
}

class _HadethTabState extends State<HadethTab> {
  List<HadethModel> hadethList = [];

  @override
  Widget build(BuildContext context) {
    if (hadethList.isEmpty) {
      loadHadethFile();
    }
    return Container(
      alignment: Alignment.center,
      child: Column(
        children: [
          Image.asset('assets/images/islami_image.png'),
          hadethList.isEmpty?Center(child: CircularProgressIndicator(
            color: AppColors.primaryDark,
          )):
          CarouselSlider.builder(
            options: CarouselOptions(
              height: MediaQuery.of(context).size.height *0.66,
              enlargeCenterPage: true,
              enableInfiniteScroll: true,
              viewportFraction: 0.75,
            ),
            itemCount: hadethList.length,
            itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex) =>
                GestureDetector(
                  onTap: (){
                    Navigator.of(context).pushNamed(HadethDetails.routeNAme,
                    arguments: hadethList[itemIndex]);
                  },
                  child: Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image:DecorationImage(image: AssetImage('assets/images/hadeth_bg_image.png'),
                      fit: BoxFit.fill) ,
                      color: AppColors.primaryDark
                    ),
                    child: Column(
                      children: [
                        Text(hadethList[itemIndex].title,
                        style:AppStyle.bold24Black),
                        Expanded(
                          child: Text(hadethList[itemIndex].Content.join(),style:AppStyle.bold16Black,
                        ),)
                      ],
                    ),
                  ),
                ),
          )
        ],
      ),
    );
  }

  void loadHadethFile() async {
    for (int i = 1; i <= 50; i++) {
      String hadethContent =
          await rootBundle.loadString('assets/files/h$i.txt');
      List<String> hadethLines = hadethContent.split('\n');
      String title = hadethLines[0];
      hadethLines.removeAt(0);
      HadethModel hadethModel = HadethModel(title: title, Content: hadethLines);
      hadethList.add(hadethModel);
      setState(() {});
    }
  }
}
