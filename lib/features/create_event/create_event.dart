
import 'package:even/core/resources/assets_manager.dart';
import 'package:even/core/resources/colors_manager.dart';
import 'package:even/core/widgets/custom_elevated_button.dart';
import 'package:even/core/widgets/custom_tab_bar.dart';
import 'package:even/core/widgets/custom_text_button.dart';
import 'package:even/core/widgets/custom_text_form_field.dart';
import 'package:even/models/category_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../l10n/app_localizations.dart';

class CreateEvent extends StatefulWidget {
  const CreateEvent({super.key});

  @override
  State<CreateEvent> createState() => _CreateEventState();
}

class _CreateEventState extends State<CreateEvent> {
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  final GlobalKey<FormState> _formKey=GlobalKey<FormState>();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _titleController=TextEditingController();
    _descriptionController=TextEditingController();
  }
  @override
  void dispose() {
    // TODO: implement dispose
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.create_event),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                  child:
              Image.asset(ImagesManager.birthday)),
              SizedBox(height: 16.h,),
              CustomTabBar(
                  categories: CategoryModel.getCategoryModel(context),
                  selectedBgColor: ColorsManager.blue,
                  selectedFgColor: ColorsManager.white,
                  unSelectedBgColor: Colors.transparent,
                  unSelectedFgColor: ColorsManager.blue),
              SizedBox(height: 16.h,),
              Text(AppLocalizations.of(context)!.title,style:Theme.of(context).textTheme.titleLarge ,),
              CustomTextFormField(
                prefixIcon: Icons.edit_note_rounded,
                  labelText: AppLocalizations.of(context)!.event_title,
                  validator: (input){
                  if (input==null||input.trim().isEmpty){
                    return AppLocalizations.of(context)!.required_title;
                  }
                  return null;
                  },
                  controller: _titleController),
              SizedBox(height: 16.h,),
              Text(AppLocalizations.of(context)!.description,style:Theme.of(context).textTheme.titleLarge ,),
              CustomTextFormField(
                  labelText: AppLocalizations.of(context)!.event_description,
                  validator: (input){
                    if(input==null||input.trim().isEmpty){
                      return AppLocalizations.of(context)!.required_description;
                    }
                    return null;
                  },
                  lines: 4,
                  controller: _descriptionController),
              SizedBox(height: 16.h,),
              Row(
                children: [
                  Icon(Icons.date_range_rounded,color: ColorsManager.black,),
                  SizedBox(width: 4.w,),
                  Text(AppLocalizations.of(context)!.event_date,style: Theme.of(context).textTheme.titleLarge,),
                  Spacer(),
                  CustomTextButton(onPress: (){
                    showDatePicker(context: context, firstDate: DateTime.now(), lastDate: DateTime.now().add(Duration(days:365)));
                  }, text: AppLocalizations.of(context)!.choose_date)
                ],
              ),
              SizedBox(height: 16.h,),
              Row(
                children: [
                  Icon(Icons.access_time_outlined,color: ColorsManager.black,),
                  SizedBox(width: 4.w,),
                  Text(AppLocalizations.of(context)!.event_time,style: Theme.of(context).textTheme.titleLarge,),
                  Spacer(),
                  CustomTextButton(onPress: (){
                    showTimePicker(context: context, initialTime: TimeOfDay.now());
                  }, text: AppLocalizations.of(context)!.choose_time)
                ],
              ),
              Spacer(),
              CustomElevatedButton(onPress: _addEvent, text: AppLocalizations.of(context)!.add_event)

            ],
          ),
        ),
      ),
    );
  }

  void _addEvent() {
   if (_formKey.currentState?.validate()==false)return;
  }
}
