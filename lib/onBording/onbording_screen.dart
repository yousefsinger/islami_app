import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_app/utils/colors_app.dart';
import 'package:islami_app/home/home_screen.dart';
import 'package:islami_app/onBording/onbording_wedgit.dart';

class OnbordingScreen extends StatelessWidget {
  static const String routeNAme = 'onbording_screen';
  const OnbordingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(

      globalBackgroundColor: Color(0xff202020),

      dotsDecorator: DotsDecorator(
        color: AppColors.grayColor,
        activeColor: AppColors.primaryDark,
         activeSize: const Size(22, 10),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30)
        )
      ),

      pages: [
        PageViewModel(
            titleWidget: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset('assets/images/islami_image.png'),
            ),
            bodyWidget: OnbordingWedgit(
                image: 'assets/images/onBording_welcome.png',
                title: 'Welcome To Islmi App',
                body: '',
                bodyComplate: '')),
        PageViewModel(
            titleWidget: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset('assets/images/islami_image.png'),
            ),
            bodyWidget: OnbordingWedgit(
                image: 'assets/images/onBording_masjed.png',
                title: 'Welcome To Islami',
                body: 'We Are Very Excited To Have You In Our ',
                bodyComplate: 'Community')),
        PageViewModel(
            titleWidget: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset('assets/images/islami_image.png'),
            ),
            bodyWidget: OnbordingWedgit(
                image: 'assets/images/onBording_quran.png',
                title: 'Reading the Quran',
                body: 'Read, and your Lord is the Most Generous ',
                bodyComplate: '')),
        PageViewModel(
            titleWidget: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset('assets/images/islami_image.png'),
            ),
            bodyWidget: OnbordingWedgit(
                image: 'assets/images/onBording_doaa.png',
                title: 'Bearish',
                body: 'Praise the name of your Lord, the Most  ',
                bodyComplate: 'High')),
        PageViewModel(
            titleWidget: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset('assets/images/islami_image.png'),
            ),
            bodyWidget: OnbordingWedgit(
                image: 'assets/images/onBording_radio.png',
                title: 'Holy Quran Radio',
                body: 'You can listen to the Holy Quran Radio  ',
                bodyComplate: 'through the application for free and easily')),
      ],
      showNextButton: true,
      next: const Text('Next',style: TextStyle(
        fontWeight:FontWeight.w700,
        fontSize: 16,
        color: AppColors.primaryDark
      ),
      ),
      showDoneButton: true,
      done: const Text('Finish',style: TextStyle(
          fontWeight:FontWeight.w700,
          fontSize: 16,
          color: AppColors.primaryDark
      ),),
      showBackButton: true,
      back:const Text('Back',style: TextStyle(
          fontWeight:FontWeight.w700,
          fontSize: 16,
          color: AppColors.primaryDark
      ),),
      onDone: () {
        Navigator.pushReplacementNamed(context, HomeScreen.routeNAme);
      },
    );
  }
}
