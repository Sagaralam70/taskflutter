import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_flutter/core/app_route/app_route.dart';
import 'package:task_flutter/utils/App_String_text/String_text.dart';
import 'package:task_flutter/utils/app_colour.dart';
import 'package:task_flutter/utils/app_image.dart';
import 'package:task_flutter/widgets/Custom_textField.dart';
import 'package:task_flutter/widgets/custom_button.dart';
import 'package:task_flutter/widgets/custom_text.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(AppImages.card_learnova),
            ///this is for Login text design>>>>
            SizedBox(height: 20,),
            CustomText(text: AppString.logIn,color: Color(0xff1F1F1F),
              fontWeight: FontWeight.bold,fontSize: 24,),

            ///this is for Row design>>>>>
            SizedBox(height: 10,),
           Row(
             mainAxisAlignment: MainAxisAlignment.center,
             children: [
               CustomText(text: AppString.student,fontSize: 14,color: Color(0xff023F86),),
               SizedBox(width: 10,),
               CustomText(text: AppString.teacher,fontSize: 14,color: Color(0xff023F86),),
             ],
           ),

            SizedBox(height: 10,),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                  child: CustomText(text: AppString.email,color: Color(0xff737373),)),
            ),
            SizedBox(height: 10,),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: CustomTextField(hint: "JohnDoe@gmail.com",),
            ),


            ///this is for password field>>>>>>>
            SizedBox(height: 20,),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                  alignment: Alignment.centerLeft,
                  child: CustomText(text: AppString.password,color: Color(0xff737373),)),
            ),
            SizedBox(height: 10,),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: CustomTextField(hint: AppString.password,isPassword: true,),
            ),

            ///this is for forget password>>>>>
            SizedBox(height: 15,),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerRight,
                  child: CustomText(text: AppString.forgotPassword,color: Color(0xff008DE7),)),
            ),
        ///this is for login button>>>>>>>>>>>
            SizedBox(height: 20,),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: CustomButton(text: AppString.logIn, onPressed: (){
                Get.toNamed(AppRoute.homescreen);
              }),
            ),

            ///this is for Google login>>>>>>>>>
            SizedBox(height: 20,),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: CustomButton(text: AppString.loginWithGoogle,
                  backgroundColor: Colors.white,
                  textColor: AppColor.black,
                  onPressed: (){}),
            ),

            /// this is for text create an account>>>>>
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomText(text: AppString.newToLearnova,color: Color(0xff1F1F1F),),
                SizedBox(width: 4,),
                GestureDetector(
                    onTap: (){
                      Get.toNamed(AppRoute.createaccount);
                    },
                    child: CustomText(text: AppString.createAccount,color: Color(0xff008DE7),))
              ],
            )
          ],
        ),
      ),
    );
  }
}
