import 'package:flutter/material.dart';
import 'package:mental_welness/features/homescreen/home_screen.dart';
import 'package:mental_welness/features/doctorscreen/doctor_screen.dart';
import 'package:mental_welness/features/rankingscreen/ranking_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "Mental Welness",
    home: HomeScreen(),
    debugShowCheckedModeBanner: false,
    routes: {
      "/HomeScreen": (context) => HomeScreen(),
      "/DoctorScreen": (context) => DoctorScreen(),
      "/RankingScreen": (context) => RankingScreen(),
    },
    );
  }
}
