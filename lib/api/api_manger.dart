import 'dart:convert';

import 'package:islami_app/home/model/RecitersResponse.dart';
import 'package:islami_app/home/model/radioResponse.dart';
import 'package:http/http.dart' as http;

class ApiManager{
  static Future<RadioResponse> getRadioData()async{
    Uri url =Uri.parse('https://www.mp3quran.net/api/v3/radios?language=ar');

    try {
      var response =await http.get(url);
      var responseBody =response.body;
      var json =jsonDecode(responseBody);
      return RadioResponse.fromJson(json);
    }  catch (e) {
      throw e;
    }
  }
  static Future<RecitersResponse> getRecitersData()async{
    Uri url =Uri.parse('https://www.mp3quran.net/api/v3/reciters');

    try {
      var response =await http.get(url);
      var responseBody =response.body;
      var json =jsonDecode(responseBody);
      return RecitersResponse.fromJson(json);
    }  catch (e) {
      throw e;
    }
  }
}