import 'package:flutter/material.dart';
import 'package:sqlflite_project/screens/qoutt_home.dart';
import 'package:sqlflite_project/screens/start_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sqlflite',
      home: StartScreen(),
      routes:{
        '/qoutt_home': (context) => const QouttHome() ,
      }
      ,

    );
  }
}
