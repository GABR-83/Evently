import 'package:even/core/resources/assets_manager.dart';
import 'package:even/core/resources/colors_manager.dart';
import 'package:even/core/resources/constants.dart';
import 'package:even/core/routes_manager.dart';
import 'package:even/core/ui_utils.dart';
import 'package:even/core/utils.dart';
import 'package:even/core/widgets/custom_elevated_button.dart';
import 'package:even/core/widgets/custom_text_button.dart';
import 'package:even/core/widgets/custom_text_form_field.dart';
import 'package:even/firebase/firebase_service.dart';
import 'package:even/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../l10n/app_localizations.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool secure=true;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  var formKey=GlobalKey<FormState>();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    navigate();
    emailController=TextEditingController();
    passwordController=TextEditingController();
  }
  navigate()async{
    if (FirebaseAuth.instance.currentUser!=null){
      UserModel.currentUser=await FirebaseService.getUserFromFirestore(FirebaseAuth.instance.currentUser!.uid);
    Navigator.pushReplacementNamed(context, RoutesManager.mainLayout);
    }
  }
  @override
  void dispose() {
    // TODO: implement dispose
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
       body: Padding(
         padding: const EdgeInsets.all(14.0),
         child: SingleChildScrollView(
           child: Form(
             key: formKey,
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.stretch,
               children: [
                 Center(child: Image.asset(ImagesManager.eventlyLogo,width: 136.w,height: 186.h,)),
                 SizedBox(height: 24.h,),
                 CustomTextFormField(
                   labelText: AppLocalizations.of(context)!.email,
                   prefixIcon: Icons.email,
                   controller: emailController,
                   validator: (input){
                     if(input==null||input.trim().isEmpty){
                       return AppLocalizations.of(context)!.required_email;
                     }if(!ValidationUtils.isValidEmail(input)){
                       return AppLocalizations.of(context)!.bad_format_email;
                     }
                     return null;
                   },
                   keyboardType: TextInputType.emailAddress,),
                 SizedBox(height: 16.h,),
                 CustomTextFormField(
                   labelText: AppLocalizations.of(context)!.password,
                   secureText:secure,
                   prefixIcon: Icons.lock,
                   controller: passwordController,
                   validator: (input){
                     if(input==null||input.trim().isEmpty){
                       return AppLocalizations.of(context)!.required_password;
                     }if(input.length<6){
                       return AppLocalizations.of(context)!.password_must_be_stronger;
                     }
                     return null;
                   },
                   suffixIcon: IconButton(onPressed: (){secure=!secure;
                     setState(() {

                     });},
                       icon: Icon(secure?Icons.visibility_off:Icons.visibility)),
                   keyboardType: TextInputType.visiblePassword,),
                SizedBox(height: 12.h,),
                 CustomTextButton(onPress: (){},
                   text: AppLocalizations.of(context)!.forget_password,textAlign: TextAlign.right,),
                 SizedBox(height: 24.h,),
                 CustomElevatedButton(onPress: _login, text: AppLocalizations.of(context)!.login),
                 SizedBox(height: 16.h,),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: [
                     Text(AppLocalizations.of(context)!.dont_have_account,style: Theme.of(context).textTheme.titleSmall,),
                     CustomTextButton(onPress: (){
                       Navigator.pushNamed(context, RoutesManager.register);
                     }, text: AppLocalizations.of(context)!.create_account,)

                   ],
                 ),
                 SizedBox(height: 24.h,),
                 Row(
                   children: [
                     Expanded(child: Divider(thickness: 1,color: ColorsManager.blue,indent: 42,endIndent: 16,)),
                     Text(AppLocalizations.of(context)!.or,style: Theme.of(context).textTheme.labelSmall),
                     Expanded(child: Divider(thickness: 1,color: ColorsManager.blue,indent: 16,endIndent: 42,)),
                   ],
                 ),
                 SizedBox(height: 24.h,),
                 OutlinedButton(
                   style: OutlinedButton.styleFrom(
                     padding: EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                       side: BorderSide(color: ColorsManager.blue,width: 1.w)

                   ),
                 onPressed: (){},
                     child: Row(
                       mainAxisAlignment: MainAxisAlignment.center,
                       children: [
                         Image.asset(ImagesManager.googleLogo),
                         Text(AppLocalizations.of(context)!.login_with_google,style: GoogleFonts.inter(fontSize: 18,color: ColorsManager.blue,fontWeight: FontWeight.w500),)
                       ],
                     ))
               ],
             ),
           ),
         ),
       ),
      ),
    );
  }

  void _login() async{
    if(formKey.currentState?.validate()==false)return;
    try{
      UIUtils.showLoadingDialog(context);
     UserCredential userCredential= await FirebaseService.login(emailController.text, passwordController.text);
    UserModel.currentUser=await FirebaseService.getUserFromFirestore(userCredential.user!.uid);

    ///المفؤروض اخدهم هنا بقى وابعتهم
      UIUtils.hideDialog(context);
      Navigator.pushReplacementNamed(context, RoutesManager.mainLayout);
    }on FirebaseAuthException catch (exception){
     UIUtils.hideDialog(context);
     UIUtils.showMessage(context, FirebaseConstants.wrongEmailOrPassword);
    }catch(exception){
      UIUtils.hideDialog(context);
      UIUtils.showMessage(context, FirebaseConstants.filedToLoginMessage);
    }
  }
}

