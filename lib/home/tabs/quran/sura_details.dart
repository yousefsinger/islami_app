import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/utils/colors_app.dart';
import 'package:islami_app/home/model/sura_model.dart';
import 'package:islami_app/home/tabs/quran/sura_content_item.dart';

class SuraDetails extends StatefulWidget {
  static const String routeNAme = 'sura_details';

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
  List<String> verses = [];
  int selectedIndex =-1;

  @override
  Widget build(BuildContext context) {
    var arg = ModalRoute.of(context)?.settings.arguments as SuraModel;
    if (verses.isEmpty) {
      readLoadFile(arg.fileName);
    }
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      appBar: AppBar(
        title: Text(
          '${arg.suraEnglishName}',
        ),
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          Image.asset(
            'assets/images/quran_bg_details.png',
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.fill,
          ),
          Column(
            children: [
              SizedBox(
                height: 20,
              ),
              Text(
                '${arg.suraArabicName}',
                style: TextStyle(color: AppColors.primaryDark, fontSize: 20),
              ),
              Expanded(
                child: verses.isEmpty
                    ? Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primaryDark,
                        ),
                      )
                    : ListView.builder(
                        padding: EdgeInsets.only(top: 20),
                        itemBuilder: (context, index) {
                          final isSelected=selectedIndex ==  index;
                          return InkWell(
                            onTap: (){
                              setState(() {
                                selectedIndex =index;
                              });
                            },
                            child: SuraContentItem(
                              content: verses[index],
                              index: index,
                              isSelected: isSelected,

                            ),
                          );
                        },
                        itemCount: verses.length,
                      ),
              )
            ],
          )
        ],
      ),
    );
  }

  void readLoadFile(String fileName) async {
    String suraContent =
        await rootBundle.loadString('assets/files/$fileName');
    List<String> suraLines = suraContent.split('\n');
    verses = suraLines;
    setState(() {});
  }
}
