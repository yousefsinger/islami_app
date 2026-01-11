import 'package:flutter/material.dart';
import 'package:islami_app/utils/colors_app.dart';
import 'package:islami_app/home/tabs/hadeth/hadeth_tab.dart';
import 'package:islami_app/home/tabs/quran/quran_tab.dart';
import 'package:islami_app/home/tabs/radio/radio_tab.dart';
import 'package:islami_app/home/tabs/sebha/sebha_tab.dart';
import 'package:islami_app/home/tabs/time/time_tab.dart';

class HomeScreen extends StatefulWidget {
  static const String routeNAme = 'home_screen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex =0 ;
  List<String>backgroundImages = [
    'assets/images/quran_bg.png',
    'assets/images/hadeth_bg.png',
    'assets/images/sebha_bg.png',
    'assets/images/radio_bg.png',
    'assets/images/time_bg.png',
  ];
  List<Widget>tabs = [
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(backgroundImages[selectedIndex],
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        filterQuality: FilterQuality.high,
        ),
        Scaffold(
          bottomNavigationBar: Theme(
            data: Theme.of(context).copyWith(
              canvasColor: AppColors.primaryDark
            ),
            child: BottomNavigationBar(
              currentIndex: selectedIndex,
                onTap: (index) {
                  selectedIndex = index;
                  setState(() {
                  });
                },

                items: [
                  BottomNavigationBarItem(
                    icon: builtItemInBottomNavBar(index: 0, imageName: 'ic_quran'),
                    label: 'Quran'
                  ),
                  BottomNavigationBarItem(
                    icon:builtItemInBottomNavBar(index: 1, imageName: 'ic_hadeth'),
                      label: 'Hadeth'
                  ),
                  BottomNavigationBarItem(
                    icon: builtItemInBottomNavBar(index: 2, imageName: 'ic_sebha'),
                      label: 'Sebha'
                  ),
                  BottomNavigationBarItem(
                    icon: builtItemInBottomNavBar(index: 3, imageName: 'ic_radio'),
                      label: 'Radio'
                  ),
                  BottomNavigationBarItem(
                    icon: builtItemInBottomNavBar(index: 4, imageName: 'ic_time'),
                      label: 'Time'
                  ),
                ]),
          ),
          body: tabs[selectedIndex],
        )
      ],
    );
  }
  Widget builtItemInBottomNavBar({required int index,required String imageName}){
    return selectedIndex == index ?Container(
        padding: EdgeInsets.symmetric(vertical: 6 ,horizontal: 20),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(66),
            color:AppColors.blackBgColor
        ),
        child: ImageIcon(AssetImage('assets/images/$imageName.png'))):
    ImageIcon(AssetImage('assets/images/$imageName.png'));
  }
}
