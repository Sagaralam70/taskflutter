import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:task_flutter/core/app_route/app_route.dart';
import 'package:task_flutter/view/home_page/notification.dart';
import 'package:task_flutter/widgets/Custom_textField.dart';
import 'package:task_flutter/widgets/custom_button.dart';

import '../../utils/App_String_text/String_text.dart';
import '../../utils/app_icon.dart';
import '../../widgets/custom_text.dart';
import 'notification.dart';

class LampPage extends StatelessWidget {
  const LampPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 46, left: 0),
              child: Row(
                children: [
                  SvgPicture.asset(AppIcons.likeLogo),
                  SizedBox(width: 6),
                  CustomText(text: AppString.back, color: Colors.black),
                ],
              ),
            ),
            SizedBox(height: 20),

            Align(
              alignment: Alignment.centerLeft,
              child: CustomText(
                text: AppString.letsTestYourUnderstanding,
                fontSize: 18,
                color: Colors.black,
              ),
            ),

            SizedBox(height: 31),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    AppString.vocabulary,
                    style: TextStyle(color: Color(0xff008DE7)),
                  ),
                ),
                Spacer(),
                Icon(Icons.alarm_on),
                Text("23.03"),
              ],
            ),
            SizedBox(height: 20),
            CustomTextField(hint: AppString.myDogIsLittle),

            SizedBox(height: 20),
            CustomTextField(
              hint: AppString.scared,
              suffixIcon: SvgPicture.asset(
                AppIcons.alogo,
                width: 22,
                height: 22,
              ),
            ),

            SizedBox(height: 20),
            CustomTextField(hint: AppString.frightening),

            SizedBox(height: 20),
            CustomTextField(hint: AppString.timid),

            SizedBox(height: 20),
            CustomTextField(hint: AppString.concerned),

            SizedBox(height: 40),
            CustomButton(text: AppString.next, onPressed: () {
              Get.toNamed(AppRoute.notificationscreen2);
            }),
          ],
        ),
      ),
    );
  }
}
