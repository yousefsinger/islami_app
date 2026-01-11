import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_styles.dart';
import 'package:islami_app/utils/colors_app.dart';
import 'package:islami_app/home/model/sura_model.dart';
import 'package:islami_app/home/tabs/quran/most_recently.dart';
import 'package:islami_app/home/tabs/quran/sura_details.dart';
import 'package:islami_app/home/tabs/quran/sura_list_wedgit.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuranTab extends StatefulWidget {
  QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  String searchText = '';
  Map<String, String> lastSura = {};

  void addSuraList() {
    for (int i = 0; i < 114; i++) {
      SuraModel.suraList.add(SuraModel(
          suraEnglishName: SuraModel.suraEnglishList[i],
          suraArabicName: SuraModel.suraArabicList[i],
          numOfVerses: SuraModel.numOfVersesList[i],
          fileName: '${i + 1}.txt'));
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    addSuraList();
    loadLastSura();
  }

  List<SuraModel> filterList = SuraModel.suraList;
  List<SuraModel> searchResultList = [];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset('assets/images/islami_image.png'),
          TextField(
            style:AppStyle.bold16White,
            cursorColor: AppColors.whiteColor,
            decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide:
                        BorderSide(color: AppColors.primaryDark, width: 2)),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide:
                        BorderSide(color: AppColors.primaryDark, width: 2)),
                prefixIcon: ImageIcon(
                  AssetImage('assets/images/ic_search.png'),
                  color: AppColors.primaryDark,
                ),
                hintText: 'Sura Name',
                hintStyle: AppStyle.bold16White),
            onChanged: (text) {
              searchText = text;
              // searchResultList
              filterList = SuraModel.suraList.where((sura) {
                return sura.suraArabicName.contains(searchText) ||
                    sura.suraEnglishName
                        .toLowerCase()
                        .contains(searchText.toLowerCase());
              }).toList();
              setState(() {});
            },
          ),
          SizedBox(height: 20),
          searchText.isEmpty
              ? MostRecently(
                  suraEn: lastSura['suraEnName'] ?? "",
                  suraAr: lastSura['suraArName'] ?? "",
                  verses: lastSura['numOfVerses'] ?? "")
              : SizedBox(),
          SizedBox(height: 10),
          Text('Suras List', style: AppStyle.bold16White),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              separatorBuilder: (context, index) {
                return Divider(
                  color: AppColors.whiteColor,
                  thickness: 2,
                  indent: 45,
                  endIndent: 45,
                );
              },
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    saveLastSura(
                        suraEnName: filterList[index].suraEnglishName,
                        suraArName: filterList[index].suraArabicName,
                        numOfVerses: filterList[index].numOfVerses);
                    // Future.delayed(Duration(seconds: 2),(){
                    //   loadLastSura();
                    // });
                    Navigator.of(context).pushNamed(SuraDetails.routeNAme,
                        arguments:
                            // searchResultList.isNotEmpty?
                            //     searchResultList[index]
                            //     :
                            filterList[index]);
                  },
                  child: SuraListWedgit(
                    index: index,
                    suraModel:
                        // searchResultList.isNotEmpty?
                        //     searchResultList[index]
                        //      :
                        filterList[index],
                  ),
                );
              },
              itemCount:
                  // searchResultList.isNotEmpty ?
                  //     searchResultList.length
                  //     :
                  filterList.length,
            ),
          )
        ],
      ),
    );
  }

  Future<void> saveLastSura({
    required String suraEnName,
    required String suraArName,
    required String numOfVerses,
  }) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('suraEnName', suraEnName);
    await prefs.setString('suraArName', suraArName);
    await prefs.setString('numOfVerses', numOfVerses);
    await loadLastSura();
  }

  Future<Map<String, String>> getLastSura() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String suraEnName = prefs.getString('suraEnName') ?? "";
    String suraArName = prefs.getString('suraArName') ?? "";
    String numOfVerses = prefs.getString('numOfVerses') ?? "";
    return {
      'suraEnName': suraEnName,
      'suraArName': suraArName,
      'numOfVerses': numOfVerses,
    };
  }

  loadLastSura() async {
    lastSura = await getLastSura();
    setState(() {});
  }
}
