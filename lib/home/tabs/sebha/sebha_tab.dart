import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_styles.dart';
import 'package:islami_app/utils/colors_app.dart';
import 'package:islami_app/home/tabs/sebha/sebha_Wedgit.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(child: Image.asset('assets/images/islami_image.png')),
        SizedBox(height: 22,),
        Text('سَبِّحِ اسْمَ رَبِّكَ الأعلى ',
        style: AppStyle.bold36White
        ),
        SizedBox(height: 15,),
        Image.asset('assets/images/sebha1.png'),
        Expanded(child: SebhaWedgit())
      ],
    );
  }
}