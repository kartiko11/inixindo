
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:project/modules/auth/page/login.dart';
import 'package:project/modules/location/page/location.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
  return MaterialApp(
    home: LoginPage(),
  );
  }

}


