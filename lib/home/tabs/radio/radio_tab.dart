import 'package:flutter/material.dart';
import 'package:islami_app/api/api_manger.dart';
import 'package:islami_app/home/model/RecitersResponse.dart';
import 'package:islami_app/home/model/radioResponse.dart';
import 'package:islami_app/home/tabs/radio/reciters_item.dart';
import 'package:islami_app/utils/colors_app.dart';
import 'package:islami_app/home/tabs/radio/icon_tap.dart';
import 'package:islami_app/home/tabs/radio/radio_item.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
   int selectedIndex =0;
   int selectedRadioIndexPlay = -1;
   int selectedRadioIndexVolume = -1;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Image.asset('assets/images/islami_image.png'),
    Container(height: 40,
      margin: EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: AppColors.blackBgColor,
      ),
      child: Row(
          children: [
            IconTap(titleOfTap: 'Radio',
              isSelected: selectedIndex ==0,
              onTap: (){
              setState(() {
                selectedIndex =0;
              });
              },
            ),
            IconTap(titleOfTap: 'Reciters',
              isSelected: selectedIndex ==1,
              onTap: (){
                setState(() {
                  selectedIndex =1;
                });
              },
            ),
          ],
        ),
    ),
        selectedIndex==0 ?
        FutureBuilder(future: ApiManager.getRadioData(),
            builder: (context ,snapshot) {
          if(snapshot.connectionState ==ConnectionState.waiting){
            return Expanded(child: Center(child: CircularProgressIndicator(),));
          }else if(snapshot.hasError){
            return Column(
              children: [
                Text('something went wrong'),
                ElevatedButton(onPressed: (){
                  ApiManager.getRadioData();
                }, child: Text('try again'))
              ],
            );
          }
          RadioResponse data =snapshot.data! ;
          return Expanded(
            child: ListView.builder(itemCount: data.radios!.length,padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return RadioItem(model: data.radios![index],

                );

              },),
          );
            },
        ):
        FutureBuilder(future: ApiManager.getRecitersData(),
          builder: (context ,snapshot) {
            if(snapshot.connectionState ==ConnectionState.waiting){
              return Expanded(child: Center(child: CircularProgressIndicator(),));
            }else if(snapshot.hasError){
              return Column(
                children: [
                  Text('something went wrong'),
                  ElevatedButton(onPressed: (){
                    ApiManager.getRecitersData();
                  }, child: Text('try again'))
                ],
              );
            }
            RecitersResponse data =snapshot.data! ;
            return Expanded(
              child: ListView.builder(itemCount: data.reciters!.length,padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  return RecitersItem(model: data.reciters![index],

                  );

                },),
            );
          },
        )
      ],
    );
  }
}