import 'package:flutter/material.dart';

import '../utils/colors_app.dart';

class OnbordingWedgit extends StatelessWidget {
  final String image;
  final String title;
  final String body;
  final String bodyComplate;
  const OnbordingWedgit(
      {super.key,
      required this.image,
      required this.title,
      required this.body,
        required this.bodyComplate,
      });
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          image,
          height: MediaQuery.of(context).size.height * 0.35,
        ),
        SizedBox(
          height: 20,
        ),
        Text(
          title,
          style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryDark),
        ),
        SizedBox(
          height: 20,
        ),
        Text(
          body,
          style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryDark),
        ),
        Text(
         bodyComplate,
          style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryDark),
        ),
      ],
    );
  }
}
