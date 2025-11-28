import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:task_flutter/utils/App_String_text/String_text.dart';
import 'package:task_flutter/utils/app_icon.dart';
import 'package:task_flutter/utils/app_image.dart';
import 'package:task_flutter/widgets/Custom_language_tapbar.dart';
import 'package:task_flutter/widgets/Custom_tap_bar.dart';
import 'package:task_flutter/widgets/custom_text.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 50),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  Expanded(
                    child: CustomText(
                      text: AppString.learnThroughWatchingReels,
                      color: Color(0xff1F1F1F),
                    ),
                  ),
                  SvgPicture.asset(
                    AppIcons.searchLogoWhite,
                    height: 24,
                    width: 24,
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            CustomTabHeader(),
            SizedBox(height: 20),
            CustomTapBar(),
            SizedBox(height: 20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(

                children: [
                  Image.asset(AppImages.young_student),
                  SizedBox(width: 10,),
                  Image.asset(AppImages.studying_together),
                ],
              ),
            ),
            SizedBox(height: 15,),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                Image.asset(AppImages.girl_couplecafe),
                  SizedBox(width: 15,),
                  Image.asset(AppImages.studying_teamwork)
              ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
