import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:todo_app/constants/color.dart';
import 'package:todo_app/constants/strings.dart';
import 'package:todo_app/extensions/extensions.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    "test toast".toast;
    Future.delayed(Duration(seconds: 5),(){
      if(mounted){
        Navigator.of(context).pushReplacementNamed(AppStrings.homeRoute);
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle, size: 100, color: appColor.whiteColor),
            20.gap,
            const Text(
              AppStrings.appName,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: appColor.whiteColor,
              ),
            ),
            30.gap,
            Text(
              AppStrings.appSlogan,
              style: TextStyle(fontSize: 24, color: appColor.whiteColor),
            ),
          ],
        ),
      ),
      backgroundColor: appColor.darkBlueColor,
      bottomSheet: Padding(
        padding: const EdgeInsets.all(15.0),
        child: CircularProgressIndicator(color: appColor.whiteColor),
      ),
    );
  }
}
