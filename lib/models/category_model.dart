import 'package:even/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class CategoryModel{
  int id;
  String name;
  IconData iconData;
  String imagePath;
  CategoryModel({required this.id,required this.name,required this.iconData,required this.imagePath});
  static List<CategoryModel>getCategoryModelWithAll(BuildContext context){
    AppLocalizations appLocalizations=AppLocalizations.of(context)!;
    return [
      CategoryModel(id: 0, name: appLocalizations.all, iconData: Icons.all_inclusive_outlined, imagePath: "imagePath"),
      CategoryModel(id: 1, name: appLocalizations.sports, iconData: Icons.directions_bike_outlined, imagePath: "imagePath"),
      CategoryModel(id: 2, name: appLocalizations.birthday, iconData: Icons.cake, imagePath: "imagePath"),
      CategoryModel(id: 3, name: appLocalizations.meeting, iconData: Icons.laptop_mac_rounded, imagePath: "imagePath"),
      CategoryModel(id: 4, name: appLocalizations.gaming, iconData: Icons.gamepad_rounded, imagePath: "imagePath"),
      CategoryModel(id: 5, name: appLocalizations.eating, iconData: Icons.lunch_dining_sharp, imagePath: "imagePath"),
      CategoryModel(id: 6, name: appLocalizations.holiday, iconData: Icons.holiday_village_outlined, imagePath: "imagePath"),
      CategoryModel(id: 7, name: appLocalizations.exhibition, iconData: Icons.water_drop_rounded, imagePath: "imagePath"),
      CategoryModel(id: 8, name: appLocalizations.work_shop, iconData: Icons.workspaces_rounded, imagePath: "imagePath"),
      CategoryModel(id: 9, name: appLocalizations.book_club, iconData: Icons.book_rounded, imagePath: "imagePath"),
    ];
  }
  static List<CategoryModel>getCategoryModel(BuildContext context){
    AppLocalizations appLocalizations=AppLocalizations.of(context)!;
    return [
      CategoryModel(id: 0, name: appLocalizations.sports, iconData: Icons.directions_bike_outlined, imagePath: "imagePath"),
      CategoryModel(id: 1, name: appLocalizations.birthday, iconData: Icons.cake, imagePath: "imagePath"),
      CategoryModel(id: 2, name: appLocalizations.meeting, iconData: Icons.laptop_mac_rounded, imagePath: "imagePath"),
      CategoryModel(id: 3, name: appLocalizations.gaming, iconData: Icons.gamepad_rounded, imagePath: "imagePath"),
      CategoryModel(id: 4, name: appLocalizations.eating, iconData: Icons.lunch_dining_sharp, imagePath: "imagePath"),
      CategoryModel(id: 5, name: appLocalizations.holiday, iconData: Icons.holiday_village_outlined, imagePath: "imagePath"),
      CategoryModel(id: 6, name: appLocalizations.exhibition, iconData: Icons.water_drop_rounded, imagePath: "imagePath"),
      CategoryModel(id: 7, name: appLocalizations.work_shop, iconData: Icons.workspaces_rounded, imagePath: "imagePath"),
      CategoryModel(id: 8, name: appLocalizations.book_club, iconData: Icons.book_rounded, imagePath: "imagePath"),
    ];
  }
  // static List<CategoryModel> categoriesWithAll=[
  //   CategoryModel(id: 0, name: "All", iconData: Icons.all_inclusive_outlined, imagePath: "imagePath"),
  //   CategoryModel(id: 1, name: "Sports", iconData: Icons.directions_bike_outlined, imagePath: "imagePath"),
  //   CategoryModel(id: 2, name: "BirthDay", iconData: Icons.cake, imagePath: "imagePath"),
  //   CategoryModel(id: 3, name: "Meeting", iconData: Icons.laptop_mac_rounded, imagePath: "imagePath"),
  //   CategoryModel(id: 4, name: "Gaming", iconData: Icons.gamepad_rounded, imagePath: "imagePath"),
  //   CategoryModel(id: 5, name: "Eating", iconData: Icons.lunch_dining_sharp, imagePath: "imagePath"),
  //   CategoryModel(id: 6, name: "Holiday", iconData: Icons.holiday_village_outlined, imagePath: "imagePath"),
  //   CategoryModel(id: 7, name: "Exhibition", iconData: Icons.water_drop_rounded, imagePath: "imagePath"),
  //   CategoryModel(id: 8, name: "Work Shop", iconData: Icons.workspaces_rounded, imagePath: "imagePath"),
  //   CategoryModel(id: 9, name: "Book Club", iconData: Icons.book_rounded, imagePath: "imagePath"),
  // ];
  // static List<CategoryModel> categories=[
  //   CategoryModel(id: 0, name: "Sports", iconData: Icons.directions_bike_outlined, imagePath: "imagePath"),
  //   CategoryModel(id: 1, name: "BirthDay", iconData: Icons.cake, imagePath: "imagePath"),
  //   CategoryModel(id: 2, name: "Meeting", iconData: Icons.laptop_mac_rounded, imagePath: "imagePath"),
  //   CategoryModel(id: 3, name: "Gaming", iconData: Icons.gamepad_rounded, imagePath: "imagePath"),
  //   CategoryModel(id: 4, name: "Eating", iconData: Icons.lunch_dining_sharp, imagePath: "imagePath"),
  //   CategoryModel(id: 5, name: "Holiday", iconData: Icons.holiday_village_outlined, imagePath: "imagePath"),
  //   CategoryModel(id: 6, name: "Exhibition", iconData: Icons.water_drop_rounded, imagePath: "imagePath"),
  //   CategoryModel(id: 7, name: "Work Shop", iconData: Icons.workspaces_rounded, imagePath: "imagePath"),
  //   CategoryModel(id: 8, name: "Book Club", iconData: Icons.book_rounded, imagePath: "imagePath"),
  // ];
}