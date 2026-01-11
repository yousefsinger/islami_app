import 'package:flutter/material.dart';

import '../../../utils/colors_app.dart';

class IconTap extends StatelessWidget {
  String titleOfTap;
  final bool isSelected;
  VoidCallback  onTap;
  IconTap({required this.titleOfTap,required this.isSelected,required this.onTap});

  @override
  Widget build(BuildContext context) {
    return FilledButton(style: FilledButton.styleFrom(
        backgroundColor: isSelected?AppColors.primaryDark: Colors.transparent,
        fixedSize: Size(185, 40),
        foregroundColor: isSelected ?AppColors.blackColor: AppColors.whiteColor,shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12)
    )
    ),
        onPressed: onTap,
        child: Text(titleOfTap));
  }
}
