import 'package:even/core/resources/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class ThemeManager {
  static final ThemeData light = ThemeData(
    dividerColor: ColorsManager.white,
   primaryColor: ColorsManager.blue,
    iconTheme: IconThemeData(color: ColorsManager.white),
    useMaterial3: false,
      appBarTheme: AppBarTheme(
        backgroundColor: ColorsManager.whiteBlue,
        foregroundColor: ColorsManager.blue,
        titleTextStyle: GoogleFonts.roboto(
            fontSize: 24,
            color: ColorsManager.blue,
            fontWeight: FontWeight.w400),
            centerTitle: true
      ),
          scaffoldBackgroundColor: ColorsManager.whiteBlue,
    inputDecorationTheme: InputDecorationTheme(
      suffixIconColor: ColorsManager.grey,
      prefixIconColor: ColorsManager.grey,
      labelStyle: GoogleFonts.inter(fontSize: 16.sp,color: ColorsManager.grey,fontWeight: FontWeight.w300),
  enabledBorder:OutlineInputBorder(
  borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(color: ColorsManager.grey,width: 1.w)
  ),
  focusedBorder:OutlineInputBorder(
  borderRadius: BorderRadius.circular(12.r),
  borderSide: BorderSide(color: ColorsManager.blue,width: 1.w)
  ) ,
  errorBorder:OutlineInputBorder(
  borderRadius: BorderRadius.circular(12.r),
  borderSide: BorderSide(color: ColorsManager.red,width: 1.w)
  ) ,
  focusedErrorBorder: OutlineInputBorder(
  borderRadius: BorderRadius.circular(12.r),
  borderSide: BorderSide(color: ColorsManager.red,width: 1.w)
  ),
    ),
      cardTheme: CardThemeData(
        color: ColorsManager.white
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r)
        ),
        backgroundColor: ColorsManager.blue,
        foregroundColor: ColorsManager.white,
        textStyle: GoogleFonts.inter(fontSize: 22.sp,color: ColorsManager.white,fontWeight: FontWeight.w500),

      ),
    ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: ColorsManager.blue,
        foregroundColor: ColorsManager.white,
        shape: StadiumBorder(side: BorderSide(color: ColorsManager.white,width: 4))
      ),
      bottomAppBarTheme:BottomAppBarThemeData(
        color: ColorsManager.blue,
        shape: CircularNotchedRectangle()
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: ColorsManager.white,
        unselectedItemColor: ColorsManager.white
      ),

      textTheme: TextTheme(
        headlineSmall:  GoogleFonts.inter(
            fontWeight: FontWeight.w400,
            fontSize: 14.sp,
            color: ColorsManager.whiteBlue),
        headlineMedium: GoogleFonts.inter(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: ColorsManager.blue),
        headlineLarge:  GoogleFonts.inter(
            fontSize: 24.sp,
            fontWeight: FontWeight.w700,
            color: ColorsManager.whiteBlue),
        titleLarge: GoogleFonts.inter(
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
            color: ColorsManager.black),
        titleSmall: GoogleFonts.inter(
          fontSize: 16.sp,
          color: ColorsManager.black,
          fontWeight: FontWeight.w500,
        ),
        titleMedium: GoogleFonts.inter(
            fontSize: 14.sp,
            fontWeight:FontWeight.bold,
            color: ColorsManager.black),
        labelSmall: GoogleFonts.inter(
            fontSize: 14.sp,
            fontWeight:FontWeight.bold,
            color: ColorsManager.blue),
        labelLarge: GoogleFonts.inter(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: ColorsManager.black),
        labelMedium: GoogleFonts.inter(
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
            color: ColorsManager.grey)
  )
  );

  static final ThemeData dark = ThemeData(
      primaryColor: ColorsManager.darkBlue,
      dividerColor: ColorsManager.darkBlue,
      iconTheme: IconThemeData(color: ColorsManager.white),
      useMaterial3: false,
      appBarTheme: AppBarTheme(
          backgroundColor: ColorsManager.darkBlue,
          foregroundColor: ColorsManager.blue,
          titleTextStyle: GoogleFonts.roboto(
              fontSize: 24,
              color: ColorsManager.blue,
              fontWeight: FontWeight.w400),
          centerTitle: true
      ),
      scaffoldBackgroundColor: ColorsManager.darkBlue,
      inputDecorationTheme: InputDecorationTheme(
        suffixIconColor: ColorsManager.ofwhite,
        prefixIconColor: ColorsManager.ofwhite,
        labelStyle: GoogleFonts.inter(
            fontSize: 16.sp,
            color: ColorsManager.ofwhite,fontWeight: FontWeight.w300),
        enabledBorder:OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide(color: ColorsManager.blue,width: 1.w)
        ),
        focusedBorder:OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide(color: ColorsManager.blue,width: 1.w)
        ) ,
        errorBorder:OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide(color: ColorsManager.red,width: 1.w)
        ) ,
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide(color: ColorsManager.red,width: 1.w)
        ),
      ),
      cardTheme: CardThemeData(
          color: ColorsManager.darkBlue
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r)
          ),
          backgroundColor: ColorsManager.blue,
          foregroundColor: ColorsManager.white,
          textStyle: GoogleFonts.inter(fontSize: 22.sp,color: ColorsManager.white,fontWeight: FontWeight.w500),

        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: ColorsManager.darkBlue,
          foregroundColor: ColorsManager.ofwhite,
          shape: StadiumBorder(side: BorderSide(color: ColorsManager.ofwhite,width: 4))
      ),
      bottomAppBarTheme:BottomAppBarThemeData(
          color: ColorsManager.darkBlue,
          shape: CircularNotchedRectangle()
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: Colors.transparent,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: ColorsManager.ofwhite,
          unselectedItemColor: ColorsManager.ofwhite
      ),
      textTheme: TextTheme(
          headlineSmall:  GoogleFonts.inter(
              fontWeight: FontWeight.w400,
              fontSize: 14.sp,
              color: ColorsManager.whiteBlue),
          headlineMedium: GoogleFonts.inter(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: ColorsManager.blue),
          headlineLarge:  GoogleFonts.inter(
              fontSize: 24.sp,
              fontWeight: FontWeight.w700,
              color: ColorsManager.whiteBlue),
          titleLarge: GoogleFonts.inter(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: ColorsManager.black),
          titleSmall: GoogleFonts.inter(
            fontSize: 16.sp,
            color: ColorsManager.ofwhite,
            fontWeight: FontWeight.w500,
          ),
          titleMedium: GoogleFonts.inter(
              fontSize: 14.sp,
              fontWeight:FontWeight.bold,
              color: ColorsManager.black),
          labelSmall: GoogleFonts.inter(
              fontSize: 14.sp,
              fontWeight:FontWeight.bold,
              color: ColorsManager.blue),
          labelLarge: GoogleFonts.inter(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: ColorsManager.ofwhite),
          labelMedium: GoogleFonts.inter(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: ColorsManager.white)
      )
  );

}