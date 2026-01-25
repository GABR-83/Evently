
import 'package:even/core/extensions/date_time_ex.dart';
import 'package:even/core/resources/assets_manager.dart';
import 'package:even/core/resources/colors_manager.dart';
import 'package:even/core/widgets/custom_elevated_button.dart';
import 'package:even/core/widgets/custom_tab_bar.dart';
import 'package:even/core/widgets/custom_text_button.dart';
import 'package:even/core/widgets/custom_text_form_field.dart';
import 'package:even/models/category_model.dart';
import 'package:even/providers/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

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
  DateTime selectedDate=DateTime.now();
  TimeOfDay selectedTime=TimeOfDay.now();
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
    ThemeProvider themeProvider=Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.create_event),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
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
                  Text(AppLocalizations.of(context)!.title,style:Theme.of(context).textTheme.titleSmall ,),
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
                  Text(AppLocalizations.of(context)!.description,style:Theme.of(context).textTheme.titleSmall ,),
                  SizedBox(height: 4.h,),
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
                      Icon(Icons.date_range_rounded,color: themeProvider.isDarkEnabled?ColorsManager.white:ColorsManager.black,),
                      SizedBox(width: 4.w,),
                      Text(
                       selectedDate.toFormattedDate,
                        style: Theme.of(context).textTheme.titleSmall,),
                      Spacer(),
                      CustomTextButton(onPress:_selectEventDate
                          , text: AppLocalizations.of(context)!.choose_date)
                    ],
                  ),
                  SizedBox(height: 16.h,),
                  Row(
                    children: [
                      Icon(Icons.access_time_outlined,color: themeProvider.isDarkEnabled?ColorsManager.white:ColorsManager.black,),
                      SizedBox(width: 4.w,),
                      Text(
                       selectedDate.toFormattedTime,
                        style: Theme.of(context).textTheme.titleSmall,),
                      Spacer(),
                      CustomTextButton(onPress:_selectEventTime,
                          text: AppLocalizations.of(context)!.choose_time)
                    ],
                  ),
                  SizedBox(height: 60.h),
                  CustomElevatedButton(onPress: _addEvent, text: AppLocalizations.of(context)!.add_event)

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _addEvent() {
   if (_formKey.currentState?.validate()==false)return;
  }

  void _selectEventDate() async {
   selectedDate=await showDatePicker(context: context, firstDate: DateTime.now(), lastDate: DateTime.now().add(Duration(days: 365)))??selectedDate;
   selectedDate=selectedDate.copyWith(hour: selectedTime.hour,minute: selectedTime.minute);
   setState(() {

   });
  }

  void _selectEventTime()async {
    selectedTime=await showTimePicker(context: context, initialTime: TimeOfDay.now())??selectedTime;
    selectedDate=selectedDate.copyWith(hour: selectedTime.hour,minute: selectedTime.minute);
    setState(() {

    });
  }
}
