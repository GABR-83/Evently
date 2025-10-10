import 'package:even/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextButton extends StatelessWidget {
  const CustomTextButton({super.key,required this.onPress,required this.text,this.textAlign=TextAlign.center});
  final VoidCallback onPress;
  final String text;
  final TextAlign textAlign;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPress,
        child: Text(text,textAlign: textAlign,style: GoogleFonts.inter(
            fontSize: 14.sp,
            color: ColorsManager.blue,
            fontWeight: FontWeight.bold,fontStyle: FontStyle.italic,
            decoration: TextDecoration.underline,decorationColor: ColorsManager.blue),));
  }
}
