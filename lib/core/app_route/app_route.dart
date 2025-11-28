
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:task_flutter/view/home_page/all_home_screen.dart';
import 'package:task_flutter/view/home_page/book_page.dart';
import 'package:task_flutter/view/home_page/home_page.dart';
import 'package:task_flutter/view/home_page/lamp_page.dart';
import 'package:task_flutter/view/home_page/notification.dart';
import 'package:task_flutter/view/home_page/profile_page.dart';
import 'package:task_flutter/view/home_page/shorts_page.dart';

import 'package:task_flutter/view/user_page/create_account_page.dart';
import 'package:task_flutter/view/user_page/login_page.dart';






class AppRoute {
  ///==================== Initial Routes ====================
  static const String loginpage = "/loginpage";
  static const String createaccount = "/createaccount";
  static const String homepage = "/homepage";
  static const String homescreen = "/homescreen";
  static const String bookpage = "/bookpage";
  static const String lamppage = "/lamppage";
  static const String profilepage = "/profilepage";
  static const String youtubepage = "/youtubepage";
  static const String notificationscreen2 = "/notificationscreen2";







  static List<GetPage> routes = [
    ///==================== Authentication  Routes ====================

    GetPage(name: loginpage, page: () => LoginPage ()),
    GetPage(name: createaccount, page: () =>  CreateAccountPage()),
    GetPage(name: homepage, page: () =>  HomeScreen()),
    GetPage(name: homescreen, page: () =>  HomeScreen()),
    GetPage(name: bookpage, page: () =>  BookPage()),
    GetPage(name: lamppage, page: () =>  LampPage()),
    GetPage(name: profilepage, page: () =>  Profilescreen()),
    GetPage(name: youtubepage, page: () =>  Youtubescreen()),
    GetPage(name: notificationscreen2, page: () =>  Notificationscreen2()),








  ];
}