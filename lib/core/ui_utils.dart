import 'package:even/core/resources/colors_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class UIUtils{
  static void showLoadingDialog(BuildContext context, {bool isDismissible = false}){
    showDialog(
      barrierDismissible: isDismissible,
        context: context,
        builder:(context)=>PopScope(
          canPop: isDismissible,
          child: CupertinoAlertDialog(
                content: Column(
          mainAxisSize: MainAxisSize.min,
                children: [
          CircularProgressIndicator(),
                ],
              ),),
        ));
}

  static void hideDialog(BuildContext context){
    Navigator.pop(context);
  }

  static void showMessage(BuildContext context,String message){
    showDialog(context: context, builder: (context)=>CupertinoAlertDialog(
      content: Text(
        message,
        style: GoogleFonts.inter(
            fontSize: 18,
            color: ColorsManager.black,
        fontWeight: FontWeight.w500,
        ),),));
  }
}