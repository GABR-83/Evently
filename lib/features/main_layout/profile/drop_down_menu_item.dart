import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/resources/colors_manager.dart';

class DropDownMenuItem extends StatelessWidget {
  const DropDownMenuItem({super.key,
    required this.label,
    required this.menuItems,
    required this.selectedItem,
  required this.onChange});
  final String label;
  final List<String> menuItems;
  final String selectedItem;
  final void Function(String?) onChange;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
       children: [
         Text(label,style: Theme.of(context).textTheme.labelLarge,),
         SizedBox(height: 16.h,),
         Container(
           padding: EdgeInsets.all(8),
           width: double.infinity,
           height: 70,
           decoration: BoxDecoration(
               borderRadius: BorderRadius.circular(16),
               border: Border.all(color: ColorsManager.blue)
           ),
           child: Row(
             children: [
               Text(selectedItem,style: Theme.of(context).textTheme.headlineMedium,),
               Spacer(),
               DropdownButton<String>(
                 dropdownColor: Theme.of(context).dividerColor,
                 style: Theme.of(context).textTheme.titleSmall,
                 underline: Container(),
                 iconEnabledColor: ColorsManager.blue,
                 items:menuItems.map((String value) {
                   return DropdownMenuItem<String>(
                     value: value,
                     child: Text(value),
                   );
                 }).toList(),
                 onChanged: onChange,
               )
             ],
           ),
         )
       ],
      ),
    );
  }
}
