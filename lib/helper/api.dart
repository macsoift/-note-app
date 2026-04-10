import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiHelper{
    Future<dynamic> getData({required url})async {
      var responce = await http.get(Uri.parse(url));  

      if (responce.statusCode == 200){
        return jsonDecode(responce.body);
      }else{
        throw Exception("$responce.statusCode");
      }
    }

    Future<dynamic> postData({required String url , @required dynamic body, @required String? token })async{
      http.Response responce = await http.post(Uri.parse(url), body : body ,headers : {
          
      });
    }
}