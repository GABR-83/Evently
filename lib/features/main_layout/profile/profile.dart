import 'package:even/core/resources/assets_manager.dart';
import 'package:even/core/resources/colors_manager.dart';
import 'package:even/core/routes_manager.dart';
import 'package:even/features/main_layout/profile/drop_down_menu_item.dart';
import 'package:even/firebase/firebase_service.dart';
import 'package:even/models/user_model.dart';
import 'package:even/providers/language_provider.dart';
import 'package:even/providers/theme_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../l10n/app_localizations.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    var themeProvider=Provider.of<ThemeProvider>(context);
    var languageProvider=Provider.of<LanguageProvider>(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(16.sp),
          width: double.infinity,

          decoration: BoxDecoration(
            color: ColorsManager.blue,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(66.r)
            )
          ),
          child: SafeArea(
            top: true,
            bottom: false,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
              Image.asset(ImagesManager.profileImage),
                SizedBox(width: 16.w,),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(UserModel.currentUser!.name,style: GoogleFonts.inter(fontSize: 24.sp,fontWeight: FontWeight.bold,color: ColorsManager.white),),
                    Text(UserModel.currentUser!.email,style: GoogleFonts.inter(fontSize: 16.sp,fontWeight: FontWeight.w500,color: ColorsManager.white),)
                  ],
                )
              ],
            ),
          ),
        ),
        SizedBox(height: 24.h,),
        DropDownMenuItem(
         onChange: (newLang){
           languageProvider.changeAppLang(newLang=="English"?"en":"ar");
         },
          label: AppLocalizations.of(context)!.language,
          selectedItem:languageProvider.isEnglishEnabled?"English":"Arabic",
          menuItems: ["English","Arabic"],),
        SizedBox(height: 16.h,),
        DropDownMenuItem(
          onChange: (newTheme){
            themeProvider.changeAppTheme(
                newTheme==AppLocalizations.of(context)?.light?ThemeMode.light:ThemeMode.dark);
          },
          label:AppLocalizations.of(context)!.theme,
          selectedItem:themeProvider.isDarkEnabled?AppLocalizations.of(context)!.dark:AppLocalizations.of(context)!.light,
          menuItems: [AppLocalizations.of(context)!.light,AppLocalizations.of(context)!.dark],),
       SizedBox(height: 200.h,),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 14),
          child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 16,horizontal: 16),
                backgroundColor: ColorsManager.red,
                foregroundColor: ColorsManager.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r)
                )
              ),
              onPressed: _logout,
              child: Row(
                children: [
                  Icon(Icons.logout_outlined),
                  SizedBox(width: 8.w,),
                  Text(AppLocalizations.of(context)!.logout)
                ],
              )),
        )
      ],
    );
  }

  void _logout() async{
     FirebaseService.logOut();
    Navigator.pushReplacementNamed(context, RoutesManager.login);
  }
}
