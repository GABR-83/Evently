import 'package:even/core/resources/colors_manager.dart';
import 'package:even/core/widgets/event_item.dart';
import 'package:even/models/category_model.dart';
import 'package:even/models/event_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../l10n/app_localizations.dart';

class Favourite extends StatelessWidget {
  const Favourite({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextFormField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  prefixIconColor: ColorsManager.blue,
                  hintText: AppLocalizations.of(context)!.search_for_event,
                  hintStyle: GoogleFonts.inter(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: ColorsManager.blue)
                ),
              ),
            ),
            SizedBox(height: 16.h,),
            Expanded(
              child: ListView.separated(
                padding: REdgeInsets.symmetric(vertical: 16.h),
                separatorBuilder:(context,index)=>SizedBox(height: 8.h,) ,
                itemBuilder:
                  (context,index)=>EventItem(
                      event:EventModel(
                          category:CategoryModel.getCategoryModelWithAll(context)[2],
                          title: "title",
                          description: "description",
                          dateTime: DateTime.now(),
                          timeOfDay: TimeOfDay.now(),)),
              itemCount: 20,),
            )
          ]
        ),
      ),
    );
  }
}
