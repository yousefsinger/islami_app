import 'package:flutter/material.dart';

import '../../../utils/app_styles.dart';
import '../../../utils/colors_app.dart';

class MostRecently extends StatelessWidget {
  String suraEn;
  String suraAr;
  String verses;

  MostRecently({
    required this.suraEn,
    required this.suraAr,
    required this.verses,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Most Recently ', style: AppStyle.bold16White),
        SizedBox(height: 10),
        Container(
          height: MediaQuery.of(context).size.height *0.16,
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 17),
          decoration: BoxDecoration(
            color: AppColors.primaryDark,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(suraEn,style: AppStyle.bold24Black,),
                  Text(suraAr,style: AppStyle.bold24Black),
                  Text('$verses verses',style: AppStyle.bold14Black),
                ],
              ),
              Image.asset('assets/images/img_most_recent.png')
            ],
          ),
        ),
      ],
    );
  }
}
