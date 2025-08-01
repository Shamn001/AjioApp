import 'package:ajio/bottom_nav.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: 'ProximaNova'
      ),
      title: 'Ajio',
      debugShowCheckedModeBanner: false,
      home: BottomNav(),
    );
  }
}