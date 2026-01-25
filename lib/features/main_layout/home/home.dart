import 'package:even/core/resources/colors_manager.dart';
import 'package:even/core/widgets/custom_tab_bar.dart';
import 'package:even/core/widgets/custom_tab_item.dart';
import 'package:even/core/widgets/event_item.dart';
import 'package:even/models/category_model.dart';
import 'package:even/models/event_model.dart';
import 'package:even/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../l10n/app_localizations.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  //int selectedIndex=0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 200.h,
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor,
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(16.r)
            )
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(AppLocalizations.of(context)!.welcome_message,style: Theme.of(context).textTheme.headlineSmall),
                          Text(UserModel.currentUser!.name,
                          style: Theme.of(context).textTheme.headlineLarge),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Icon(Icons.location_on_outlined,),
                              SizedBox(width: 4.w,),
                              Text("Cairo , Egypt",style: Theme.of(context).textTheme.headlineSmall)
                            ],
                          )
                        ],
                        ),
                      Spacer(),
                      Icon(Icons.light_mode,),
                        SizedBox(width: 4.w,),
                        Card(
                              color: ColorsManager.ofwhite,
                            child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("EN",style: Theme.of(context).textTheme.labelSmall),
                        ))
                      ],
                    ),
                  ),
                 CustomTabBar(
                   categories: CategoryModel.getCategoryModelWithAll(context),
                   selectedBgColor: ColorsManager.whiteBlue,
                   selectedFgColor: ColorsManager.blue,
                   unSelectedBgColor: Colors.transparent,
                   unSelectedFgColor: ColorsManager.white,)
                ],
            ),
          ),
        ),
        Expanded(child: ListView.separated(
          padding: REdgeInsets.symmetric(vertical: 16.h),
          separatorBuilder: (context,index)=>SizedBox(height: 16.h,),
          itemBuilder: (context,index)=>EventItem(
            event: EventModel(
                category: CategoryModel.getCategoryModelWithAll(context)[2],
                title: "title",
                description: "description",
                dateTime: DateTime.now(),
                timeOfDay: TimeOfDay.now(),),),
          itemCount: 20,))
      ],
    );
  }
}
