import 'package:flutter/material.dart';
import 'package:islami_app/home/model/RecitersResponse.dart';
import 'package:islami_app/home/model/radioResponse.dart';
import 'package:islami_app/provider/radio_provider.dart';
import 'package:islami_app/utils/colors_app.dart';
import 'package:provider/provider.dart';

class RecitersItem extends StatefulWidget {
  Reciters model;

  RecitersItem({
    required this.model,
  });

  @override
  State<RecitersItem> createState() => _RecitersItemState();
}

class _RecitersItemState extends State<RecitersItem> {
  String? url;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getUrl();
  }
  getUrl(){
  url= '${widget.model.moshaf![0].server}113.mp3';
  }
  @override
  Widget build(BuildContext context) {
    return Consumer<RadioProvider>(
      builder: (context, RadioProvider provider, child) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          padding: EdgeInsets.symmetric(vertical: 13),
          height: 133,
          decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.contain,
                image: AssetImage('assets/images/radio_masjed_bg_item.png'),
                alignment: Alignment.bottomCenter,
              ),
              color: AppColors.primaryDark,
              borderRadius: BorderRadius.circular(20)),
          child: Column(
            children: [
              Text(
                widget.model.name ?? '',
                style: TextStyle(fontSize: 17),
              ),
              SizedBox(
                height: 30,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                      onPressed: () {
                        provider.play(url!);
                      },
                      icon: provider.currentPlayingUrl == url &&
                              provider.isPlaying
                          ? Icon(Icons.pause, size: 30, color: Colors.black)
                          : Icon(Icons.play_arrow,
                              size: 30, color: Colors.black)),
                  SizedBox(width: 20),
                  IconButton(
                      onPressed: provider.currentPlayingUrl == url
                          ? () {
                              provider.stop();
                            }
                          : null,
                      icon: Icon(Icons.stop, size: 30, color: Colors.black)),
                  IconButton(
                      onPressed:provider.currentPlayingUrl == url? (){
                        provider.toggleMute();
                      }:null,
                      icon: provider.isMuted&&provider.currentPlayingUrl == url
                          ? Icon(Icons.volume_off,
                              size: 30, color: Colors.black)
                          : Icon(Icons.volume_up,
                              size: 30, color: Colors.black))
                ],
              )
            ],
          ),
        );
      },
    );
  }
}
