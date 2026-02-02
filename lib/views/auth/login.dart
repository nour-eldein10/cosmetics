import 'package:cosmetics/core/logic/navigation_helper.dart';
import 'package:cosmetics/core/ui/app_button.dart';
import 'package:cosmetics/core/ui/app_image.dart';
import 'package:cosmetics/core/ui/app_input.dart';
import 'package:cosmetics/core/ui/app_login_or_signup.dart';
import 'package:cosmetics/views/auth/forget_password.dart';
import 'package:cosmetics/views/auth/signup.dart';
import 'package:cosmetics/views/home/view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 30.h),
                AppImage(image: 'login_logo.png', height: 227.h, width: 283.w),
                SizedBox(height: 23.h),
                Text(
                  textAlign: TextAlign.center,
                  'login now',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 24.h),
                Text(
                  textAlign: TextAlign.center,

                  'Please enter the details below to continue',
                  style: TextStyle(
                    color: const Color(0xff434C6D).withValues(alpha: .8),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 24.h),
                const AppInput(
                  withCountryCode: true,
                  label: 'PHone number',
                  hintText: 'phone number',
                  isSuffix: true,
                ),
                SizedBox(height: 10.h,),
                const AppInput(
                  hintText: 'your password',
                  isSuffix: true,
                ),
                Align(
                  alignment: Alignment.centerRight,

                  child: TextButton(
                    onPressed: () => goTo(const ForgetPasswordView()),
                    child: const Text('Forget password'),
                  ),
                ),
                SizedBox(height: 43.h),
                AppButton(
                  title: 'login',
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      goTo(const HomeView());
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: const AppLoginOrSignup(
        isLogin: true,
      ) ,
    );
  }
}
