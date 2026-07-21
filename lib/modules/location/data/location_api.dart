import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:project/constants/api.dart';
import 'package:project/modules/auth/data/login_db.dart';
import 'package:project/modules/auth/model/auth_model.dart';
import 'package:project/modules/location/model/location_model.dart';

class LocationApi {
  Future<Map<String,String>> getHeaders() async {
    String? token = await LoginDb().getToken();
    return {
      "Authorization":"Bearer $token",
      "Content-Type": "application/json"};
  }
  Future<LocationModel?> getLocation() async{
    // try {
    final response = await http.get(Uri.parse(LOCATION_URL),
      headers: await getHeaders(),
    );
    if (response.statusCode == 200) {
      final Map<String, dynamic> responseData = jsonDecode(response.body);
      return LocationModel.fromJson(responseData);
    }
    return null;
    // }catch(e){
    //   debugPrint(e.toString());
    //   return null;
    // }
  }
}