import 'package:cosmetics/core/logic/navigation_helper.dart';
import 'package:cosmetics/core/ui/app_button.dart';
import 'package:cosmetics/core/ui/app_image.dart';
import 'package:cosmetics/core/ui/app_input.dart';
import 'package:cosmetics/core/ui/app_login_or_signup.dart';
import 'package:cosmetics/views/auth/otp.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SafeArea(child: SingleChildScrollView(
padding: EdgeInsets.symmetric(horizontal: 16.r),
child: Column(crossAxisAlignment: CrossAxisAlignment.stretch,

children: [AppImage(image: 'splash_logo_two.png',
height:100.h ,

),
SizedBox(height: 30.h,),
Text(textAlign: TextAlign.center,
'Create account',
style: TextStyle(fontSize: 24.sp,
fontWeight: FontWeight.bold),
),
SizedBox(height: 70.h,),
const AppInput(hintText: 'your name',
label: 'your name',),
SizedBox(height: 10.h,),
const AppInput(withCountryCode: true,
hintText: 'phone number',
label: 'enter your phone',),
SizedBox(height: 10.h,),
AppInput(hintText: 'your password',
label: 'create your passwrod',
isSuffix: true,),
SizedBox(height: 10.h,),
AppInput(hintText: 'confirm passwrod',
label: 'confirm passwrod',
isSuffix: true,),

SizedBox(height: 80.h,),
AppButton(title: 'Next', onPressed: () => goTo(const OtpView(isComeSignUp: true,)))








],),


      )),

bottomNavigationBar: const AppLoginOrSignup(),
      
    );
  }
}