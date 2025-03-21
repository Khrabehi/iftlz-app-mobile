import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'dart:async';


Future <List<dynamic>> gettingInfo(Response response, String pseudo) async{
  try {
    List<dynamic> result = [];
    if (response.statusCode != 200) {
      result.add(response.statusCode.toString());
      return result;
    }
    var rep = jsonDecode(response.body);
    rep = rep[0];
    if (rep.length == 0) {
      result.add('Unexpected error');
      return result;
    } else if (rep['pseudo'] == pseudo) {
      result.add(true);
      result.add(rep['email']);
      result.add(rep['pseudo']);
      return result;
    } else {
      result.add('Unexpected error');
      return result;
    }
  }catch(e){
    if (kDebugMode) {
      print(e.toString());
    }
    List<dynamic> result = [];
    result.add(e.toString());
    return result;
  }
}

Future<Response> addingInfo(Uri uri, String requestBodyJson) async{
  try {
    http.Response response = await http.post(
      uri,
      body: requestBodyJson,
      headers: <String, String>{
        'Content-Type': 'application/json',
        'Access-Control-Allow-Origin': '*',
      },
    );
    return response;
  }catch(e){
    if (kDebugMode) {
      print(e.toString());
    }
    return Response('Unexpected Error', 400);
  }
}
