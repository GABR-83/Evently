import 'package:even/config/theme/theme_manager.dart';
import 'package:even/core/prefs_manager/prefs_manager.dart';
import 'package:even/core/routes_manager.dart';
import 'package:even/firebase/firebase_service.dart';
import 'package:even/l10n/app_localizations.dart';
import 'package:even/models/user_model.dart';
import 'package:even/providers/language_provider.dart';
import 'package:even/providers/theme_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

Future<void> main()async{

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await PrefsManager.init();
  if(FirebaseAuth.instance.currentUser!=null){
    UserModel.currentUser=await FirebaseService.getUserFromFirestore(FirebaseAuth.instance.currentUser!.uid);
  }
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context)=>ThemeProvider()),
      ChangeNotifierProvider(create: (context)=>LanguageProvider()),

    ],
      child: Evently()));
}

class Evently extends StatelessWidget {
  const Evently({super.key});

  @override
  Widget build(BuildContext context) {
    var themeProvider=Provider.of<ThemeProvider>(context);
    var languageProvider=Provider.of<LanguageProvider>(context);
    return ScreenUtilInit(
      designSize: Size(393, 841),
      minTextAdapt: true,
      splitScreenMode: true,
      builder:(context,child)=> MaterialApp(
        debugShowCheckedModeBanner: false,
        onGenerateRoute:RoutesManager.getRoute,
        initialRoute:FirebaseAuth.instance.currentUser==null?RoutesManager.login:RoutesManager.mainLayout,
        theme: ThemeManager.light,
        darkTheme: ThemeManager.dark,
        themeMode: themeProvider.currentTheme,
        locale: Locale(languageProvider.currentLang),
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: [
          Locale('en'), // English
          Locale('ar'), // Spanish
        ],

      ),
    );
  }
}
