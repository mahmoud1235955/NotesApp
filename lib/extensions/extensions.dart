import 'package:flutter/widgets.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:todo_app/constants/color.dart';
extension NumberExtension on num {
 SizedBox get gap=> SizedBox(height: toDouble(),width: toDouble(),);
}
extension StringExtension on String {
 Future<bool?>get toast=> Fluttertoast.showToast(
        msg: this,  
        backgroundColor: appColor.darkBlueColor,
        textColor: appColor.whiteColor,
        fontSize: 16.0
    );
}

