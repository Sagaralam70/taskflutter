import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:task_flutter/core/app_route/app_route.dart';
import 'package:task_flutter/utils/App_String_text/String_text.dart';

import 'package:task_flutter/utils/app_image.dart';
import 'package:task_flutter/widgets/Custom_textField.dart';
import 'package:task_flutter/widgets/custom_button.dart';
import 'package:task_flutter/widgets/custom_text.dart';


class CreateAccountPage extends StatelessWidget {
  const CreateAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
          Image.asset(AppImages.card_learnova),

            ///this is for text create>>>>>>>>>

            SizedBox(height: 20,),
            CustomText(text: AppString.createAccount,fontSize: 24,
              fontWeight: FontWeight.bold,color: Color(0xff1F1F1F),),

        ///this is for Row design>>>>>>>>
            SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomText(text: AppString.student,fontSize: 14,color: Color(0xff023F86),),
                SizedBox(width: 10,),
                CustomText(text: AppString.teacher,fontSize: 14,color: Color(0xff023F86),),
              ],
            ),

           Padding(
             padding: EdgeInsets.symmetric(horizontal: 20),
             child: Column(
               children: [

                 SizedBox(height: 10,),
                 Align(
                   alignment: Alignment.centerLeft,
                   child: CustomText(text: AppString.email,color: Color(0xff737373),),),
                 ///this is for name field>>>>>>>>>>>>
                 SizedBox(height: 10,),
                 CustomTextField(hint: "John Doe",),

                 ///this is for name field>>>>>>>>>>>>
                 SizedBox(height: 10,),
                 CustomText(text: AppString.email,color: Color(0xff737373),),
                 SizedBox(height: 10,),
                 CustomTextField(hint: "JohnDoe@gmail.com",),

                 ///this is for password field>>>>>>>>>>>>
                 SizedBox(height: 10,),
                 CustomText(text: AppString.password,color: Color(0xff737373),),
                 SizedBox(height: 10,),
                 CustomTextField(hint: AppString.password,
                   isPassword: true,),

                 SizedBox(height: 10,),
                 CustomText(text: AppString.confirmPassword,color: Color(0xff737373),),

                 SizedBox(height: 10,),
                 CustomTextField(hint: AppString.confirmPassword,
                   isPassword: true,),

                 SizedBox(height: 20,),
          ///this is CustomButton and Popup show>>>>>>>>
             CustomButton(
               text: "Create Account",
               onPressed: () {
                 showDialog(
                   context: context,
                   builder: (BuildContext context) {
                     return AlertDialog(

                       shape: RoundedRectangleBorder(
                         borderRadius: BorderRadius.circular(15),
                       ),

                       title: Text("Account Created"),

                       content: SizedBox(
                         height: 750,
                         width: 350,
                         child: Column(
                           mainAxisSize: MainAxisSize.min,
                           crossAxisAlignment: CrossAxisAlignment.start,
                           children: [
                             Text(
                               "Personalizing course according to your profile",
                               style: TextStyle(fontSize: 14),
                             ),
                             SizedBox(height: 15),

                             // this is for text field>>>>>>>>
                             Text(AppString.currentSchool),
                             CustomTextField(
                               hint: "Diocesan Boys' School",
                             ),

                             SizedBox(height: 25),
                             Text(AppString.electiveSubject),

                             CustomTextField(
                               hint: "Diocesan Boys' School",
                             ),
                             SizedBox(height: 30,),
                             Text(AppString.currentGrade),
                             CustomTextField(hint: "Primary 5",),

                             SizedBox(height: 20,),
                             Text(AppString.howDidYouHearAboutUs),
                             CustomTextField(hint: "Friends",),

                             SizedBox(height: 30,),
                             CustomButton(text: "Get Started", onPressed: (){
                               Get.toNamed(AppRoute.homescreen);
                             })
                           ],
                         ),
                       ),

                       actions: [
                         TextButton(
                           onPressed: () => Navigator.pop(context),
                           child: Text("OK"),
                         )
                       ],
                     );
                   },
                 );
               },
             ),



             ///this is for offer  login page>>>>>>>>>
                 SizedBox(height: 30,),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: [

                     CustomText(text: AppString.alreadyHaveAnAccount,color: Color(0xff545454),),
                     SizedBox(width: 4,),
                     GestureDetector(
                         onTap: (){
                           Get.toNamed(AppRoute.loginpage);
                         },
                         child: CustomText(text: AppString.logIn,color: Color(0xff008DE7),)),
                   ],
                 ),

               ],
             ),
           )


          ],
        ),
      ),
    );
  }
}
