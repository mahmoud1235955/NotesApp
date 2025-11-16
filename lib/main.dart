import 'package:flutter/material.dart';
import 'package:todo_app/constants/strings.dart';
import 'package:todo_app/views/screens/add_update_screen.dart';
import 'package:todo_app/views/screens/home_screen.dart';
import 'package:todo_app/views/screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title:AppStrings.appName,
      routes: {
        AppStrings.homeRoute: (context) => HomeScreen(),
        AppStrings.add_update: (context) => AddUpdateScreen(),
        AppStrings.splash: (context) => SplashScreen(),
      },
    );
  }
}
