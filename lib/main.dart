import 'package:expandable/expandable.dart';
import 'package:fitness_app/homepage_widget.dart';
import 'package:flutter/material.dart';
import 'package:stop_watch_timer/stop_watch_timer.dart';

void main() async {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePageWidget(),
      title: 'FitnessApp',
      debugShowCheckedModeBanner: false,
    );
  }
}