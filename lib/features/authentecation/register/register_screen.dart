import 'package:cloud_firestore/cloud_firestore.dart';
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
import 'package:even/l10n/app_localizations.dart';
import 'package:even/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  bool securePassword=true;
  bool securePasswordConfirmation=true;
  var formKey=GlobalKey<FormState>();
  late TextEditingController nameController;
  late TextEditingController emailController;
 late TextEditingController passwordController;
  late TextEditingController rePasswordController;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    nameController=TextEditingController();
    emailController=TextEditingController();
    passwordController=TextEditingController();
    rePasswordController=TextEditingController();
  }
  @override
  void dispose() {
    // TODO: implement dispose
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    rePasswordController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.register),
      ),
      body:SingleChildScrollView (
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(child:
                Image.asset(ImagesManager.eventlyLogo,width: 136.w,height: 186.h,)),
                SizedBox(height: 24.h),
                CustomTextFormField(
                  labelText: AppLocalizations.of(context)!.name,
                  prefixIcon: Icons.person,
                  keyboardType: TextInputType.name,
                  controller: nameController,
                  validator: (input){
                    if(input==null||input.trim().isEmpty){
                        return AppLocalizations.of(context)!.required_name;
                    }if(input.length<4){
                      return AppLocalizations.of(context)!.name_must_be_bigger;
                    }
                    return null;
                },),
                SizedBox(height: 16.h,),
                CustomTextFormField(
                  labelText: AppLocalizations.of(context)!.email,
                  prefixIcon: Icons.email,
                  keyboardType: TextInputType.emailAddress,
                  controller: emailController,
                  validator: (input){
                    if(input==null||input.trim().isEmpty){
                      return AppLocalizations.of(context)!.required_email;
                    }if (!ValidationUtils.isValidEmail(input)){
                      return AppLocalizations.of(context)!.bad_format_email;
                    }
                    return null ;
                  },
                ),
                SizedBox(height: 16.h,),
                CustomTextFormField(
                  labelText: AppLocalizations.of(context)!.password,
                  secureText:securePassword,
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
                  suffixIcon:IconButton(onPressed: (){
                    securePassword=!securePassword;
                    setState(() {

                    });
                  },
                      icon: Icon(securePassword?Icons.visibility_off:Icons.visibility)),
                  keyboardType: TextInputType.visiblePassword,),
                SizedBox(height: 16.h,),
                CustomTextFormField(
                  labelText: AppLocalizations.of(context)!.re_password,
                  prefixIcon: Icons.lock,
                  secureText: securePasswordConfirmation,
                  validator: (input){
                    if(input==null||input.trim().isEmpty){
                      return AppLocalizations.of(context)!.confirm_the_password;
                    }if(input!=passwordController.text){
                      return AppLocalizations.of(context)!.not_matched_password;
                    }
                    return null;
                  },
                  suffixIcon: IconButton(onPressed: (){
                    securePasswordConfirmation=!securePasswordConfirmation;
                    setState(() {

                    });
                  },
                      icon: Icon(securePasswordConfirmation?Icons.visibility_off:Icons.visibility)),
                  keyboardType: TextInputType.visiblePassword, controller: null,),
                SizedBox(height: 16.h,),
                CustomElevatedButton(onPress: _createAccount, text: AppLocalizations.of(context)!.create_account),
                SizedBox(height: 12.h,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(AppLocalizations.of(context)!.already_have_account,
                      style: Theme.of(context).textTheme.titleSmall,),
                    CustomTextButton(onPress: (){
                      Navigator.pushReplacementNamed(context, RoutesManager.login);
                    }, text: AppLocalizations.of(context)!.login),
                  ],
                ),



              ],
            ),
          ),
        ),
      ),
    );
  }

  void _createAccount() async{
   try {
      if (formKey.currentState?.validate() == false) return;
      UIUtils.showLoadingDialog(context);
    UserCredential credential= await  FirebaseService.register(emailController.text, passwordController.text);
   await FirebaseService.addUserToFirestore(
       UserModel(
           id: credential.user!.uid,
           name: nameController.text,
           email: emailController.text));
    UIUtils.hideDialog(context);
      Navigator.pushReplacementNamed(context, RoutesManager.login);
    }on FirebaseAuthException catch(exception){
     UIUtils.hideDialog(context);
     if(exception.code==FirebaseConstants.weakPasswordCode){
       UIUtils.showMessage(context, FirebaseConstants.weakPasswordMessage);
     }else if(exception.code==FirebaseConstants.emailInUseCode){
       UIUtils.showMessage(context, FirebaseConstants.emailInUseMessage);

     }
   }catch(exeption){
     UIUtils.hideDialog(context);
     UIUtils.showMessage(context, FirebaseConstants.filedToRegisterMessage);
   }
  }
}

