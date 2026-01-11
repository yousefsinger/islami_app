import 'package:flutter/material.dart';
import 'package:islami_app/home/model/hadeth_model.dart';
import 'package:islami_app/utils/app_styles.dart';

import '../../../utils/colors_app.dart';

class HadethDetails extends StatelessWidget {
  static const String routeNAme = 'hadeth_details';
  @override
  Widget build(BuildContext context) {
    var args =ModalRoute.of(context)?.settings.arguments as HadethModel;
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      appBar: AppBar(),
      body: Stack(
        alignment: Alignment.center,
        children: [
          Image.asset(
            'assets/images/quran_bg_details.png',
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.fill,
          ),
          Column(
            children: [
              SizedBox(
                height: 20,
              ),
              Text(
                args.title,
                style:AppStyle.bold24PrimaryDark,
              ),
              Expanded(
                child:
                     ListView.builder(
                  padding: EdgeInsets.only(top: 20),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(22),
                      child: Text(args.Content[index], style: AppStyle.bold24PrimaryDark),
                    );
                  },
                  itemCount: args.Content.length,
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
