import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_styles.dart';
import 'package:islami_app/utils/colors_app.dart';
import 'package:islami_app/home/model/sura_model.dart';

class SuraListWedgit extends StatelessWidget {
  SuraListWedgit({required this.suraModel,required this.index});

  SuraModel suraModel;
  int index;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Image.asset('assets/images/Vector.png'),
            Text(
              '${index + 1}',
              style: AppStyle.bold20White,
            ),
          ],
        ),
        SizedBox(
          width: 24,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${suraModel.suraEnglishName}',
              style: AppStyle.bold20White,
            ),
            Text(
              '${suraModel.numOfVerses} Verses',
              style:AppStyle.bold14White,
            )
          ],
        ),
        Spacer(),
        Text(
          '${suraModel.suraArabicName}',
          style: AppStyle.bold20White,
        ),
      ],
    );
  }
}
