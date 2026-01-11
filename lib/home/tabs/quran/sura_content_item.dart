import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:islami_app/utils/colors_app.dart';

class SuraContentItem extends StatelessWidget {
  String content;
  int index;
  bool isSelected;

  SuraContentItem({required this.content,required this.index,required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 24, vertical: 4),
      padding: EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: isSelected? AppColors.primaryDark :null,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.primaryDark, width: 2)),
      child: Text(
        textAlign: TextAlign.center,
       textDirection:TextDirection.rtl,
       '$content [${index +1 }]',
        style: TextStyle(color: isSelected? AppColors.blackColor:
        AppColors.primaryDark, fontSize: 18),
      ),
    );
  }
}
