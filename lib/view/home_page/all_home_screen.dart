import 'package:flutter/material.dart';

import 'package:task_flutter/view/home_page/book_page.dart';
import 'package:task_flutter/view/home_page/home_page.dart';
import 'package:task_flutter/view/home_page/lamp_page.dart';
import 'package:task_flutter/view/home_page/profile_page.dart';
import 'package:task_flutter/view/home_page/shorts_page.dart';

import '../../widgets/Custom_Bottom_navbar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _allHomeScreen= [
    HomePage(),
Youtubescreen(),
    LampPage(),
    BookPage(),
    Profilescreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBody: true,
        backgroundColor: Colors.red,
        body:

        _allHomeScreen[_currentIndex],
        bottomNavigationBar:CustomBoomNavBar(
            currentIndex: _currentIndex,
            onTap: (index){
              setState(() {
                _currentIndex=index;
              });
            }),

        );
    }
}