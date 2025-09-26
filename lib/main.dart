import 'package:booking_apps_day_4/pages/dashboard.dart';
import 'package:booking_apps_day_4/pages/splash.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Booking Apps',
      debugShowCheckedModeBanner: false,
      home: Splash(),
    );
  }
}
