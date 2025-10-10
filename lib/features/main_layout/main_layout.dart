import 'package:even/core/resources/colors_manager.dart';
import 'package:even/core/routes_manager.dart';
import 'package:even/features/main_layout/favourite/favourite.dart';
import 'package:even/features/main_layout/home/home.dart';
import 'package:even/features/main_layout/maps/maps.dart';
import 'package:even/features/main_layout/profile/profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../l10n/app_localizations.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int selectedIndex=0;
  List<Widget> tabs=[
    Home(),
    Maps(),
    Favourite(),
    Profile()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: tabs[selectedIndex],
      floatingActionButton: _buildFab(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }
  Widget _buildFab(){
    return FloatingActionButton(
      onPressed: (){
        Navigator.pushNamed(context, RoutesManager.createEvent);
      },
      child:Icon(Icons.add) ,);
  }
  Widget _buildBottomNavBar(){
    return BottomAppBar(
      notchMargin: 4,
      child: BottomNavigationBar(
          currentIndex: selectedIndex,
          onTap: _onTap,
          items: [
            BottomNavigationBarItem(
                icon: Icon(selectedIndex==0?Icons.home_filled:Icons.home_outlined)
                ,label: AppLocalizations.of(context)!.home),
            BottomNavigationBarItem(
                icon: Icon(selectedIndex==1?Icons.location_on:Icons.location_on_outlined),
                label: AppLocalizations.of(context)!.map),
            BottomNavigationBarItem(
                icon: Icon(selectedIndex==2?Icons.favorite_outlined:Icons.favorite_border_outlined),
                label: AppLocalizations.of(context)!.favourite),
            BottomNavigationBarItem(
                icon: Icon(selectedIndex==3?Icons.person:Icons.person_2_outlined),
                label: AppLocalizations.of(context)!.profile),
          ]),
    );
}
void _onTap(int newIndex){
    setState(() {
      selectedIndex=newIndex;
    });
}
}
