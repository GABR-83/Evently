import 'package:flutter/material.dart';

import 'custom_tab_item.dart';
import '../../models/category_model.dart';
import '../resources/colors_manager.dart';

class CustomTabBar extends StatefulWidget {
  const CustomTabBar({super.key,
    required this.categories,
    required this.selectedBgColor,
    required this.selectedFgColor,
  required this.unSelectedBgColor,
  required this.unSelectedFgColor});

  @override
  State<CustomTabBar> createState() => _CustomTabBarState();
  final List<CategoryModel> categories;
final Color selectedBgColor;
final Color selectedFgColor;
final Color unSelectedBgColor;
final Color unSelectedFgColor;
}

class _CustomTabBarState extends State<CustomTabBar> {
  int selectedIndex=0;

  @override
  Widget build(BuildContext context) {
    return  DefaultTabController(
      length: CategoryModel.getCategoryModelWithAll(context).length,
      child: TabBar(
          onTap: (index){
            setState(() {
              selectedIndex=widget.categories[index].id;
            });
          },
          isScrollable: true,
          indicatorColor: Colors.transparent
          ,tabs: widget.categories.map((category)=>CustomTabItem(
        category: category,
        isSelected : selectedIndex==category.id,
        selectedBgColor: widget.selectedBgColor,
        selectedFgColor: widget.selectedFgColor,
        unSelectedBgColor: widget.unSelectedBgColor,
        unSelectedFgColor: widget.unSelectedFgColor)).toList()),
    );
  }
}
