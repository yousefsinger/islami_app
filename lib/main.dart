import 'package:flutter/material.dart';
import 'package:islami_app/home/home_screen.dart';
import 'package:islami_app/home/tabs/hadeth/hadeth_details.dart';
import 'package:islami_app/home/tabs/quran/sura_details.dart';
import 'package:islami_app/provider/radio_provider.dart';
import 'package:islami_app/provider/reciters_provider.dart';
import 'package:islami_app/utils/my_theme.dart';
import 'package:islami_app/onBording/onbording_screen.dart';
import 'package:islami_app/splash_screen.dart';
import 'package:provider/provider.dart';

void main(){
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create:(context) =>RadioProvider(), ),
      ChangeNotifierProvider(create:(context) =>RecitersProvider(), ),
    ],
        child: IslamiApp()),
  );
}
class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: SplashScreen.routeNAme,
      routes: {
        SplashScreen.routeNAme : (context) =>SplashScreen(),
        OnbordingScreen.routeNAme : (context) => OnbordingScreen(),
        HomeScreen.routeNAme : (context) => HomeScreen(),
        SuraDetails.routeNAme : (context) => SuraDetails(),
        HadethDetails.routeNAme : (context) => HadethDetails()
      },
      darkTheme: MyTheme.darkTheme,
      themeMode: ThemeMode.dark,
    );
  }
}
