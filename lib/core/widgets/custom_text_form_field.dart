import 'package:even/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({super.key,
    required this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    required this.validator,
    required this.controller,
  this.keyboardType=TextInputType.text,
    this.lines=1,
    this.secureText=false});


 final String labelText;
 final IconData? prefixIcon;
 final Widget? suffixIcon;
 final TextInputType keyboardType;
 final bool secureText;
 final String? Function(String?)? validator;
 final TextEditingController? controller;
 final int lines;
  @override
  Widget build(BuildContext context) {
    return  TextFormField(
      maxLines: lines,
      controller: controller,
      validator: validator,
      obscureText: secureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
          labelText: labelText,
          labelStyle: Theme.of(context).textTheme.labelMedium,
          alignLabelWithHint: true,
          prefixIcon:prefixIcon==null?null: Icon( prefixIcon),
        suffixIcon:suffixIcon,

      ),
    );
  }
}
