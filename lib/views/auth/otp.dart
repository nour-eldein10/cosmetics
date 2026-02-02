import 'package:cosmetics/core/logic/navigation_helper.dart';
import 'package:cosmetics/core/ui/app_resentotp.dart';
import 'package:cosmetics/core/ui/app_verify.dart';
import 'package:cosmetics/views/auth/create_passwrod.dart';
import 'package:cosmetics/views/auth/widgets/success_dialog.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/ui/app_image.dart';

import '../../core/ui/app_button.dart';
import 'package:flutter/material.dart';

class OtpView extends StatelessWidget {
  const OtpView({super.key, this.isComeSignUp = false});
  final bool isComeSignUp;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding:  EdgeInsets.symmetric(horizontal: 16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
               AppImage(
                image: 'login_logo.png',
                height: 227.h,
                width: 284.w,
              ),
               SizedBox(height: 24.h),
               Text(
                textAlign: TextAlign.center,
                'Verify Code',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
               SizedBox(
                height: 10.h,
              ),
              Text.rich(
                style: TextStyle(
                  color: const Color(0xff434C6D).withValues(alpha: .8),
                ),
                textAlign: TextAlign.center,
                const TextSpan(
                  text: 'We just sent a 4-digit verification code to \n ',

                  children: [
                    WidgetSpan(
                      child: Text(
                        textDirection: TextDirection.ltr,
                        '+20 01016082821',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    TextSpan(
                      text:
                          '. Enter the code in the box  \n  below to continue.',
                    ),
                  ],
                ),
              ),
               SizedBox(height: 40.h),
              TextButton(
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,

                  alignment: AlignmentDirectional.centerStart,
                ),
                onPressed: () => Navigator.pop(context),
                child:  Text(
                  'Edit the number',
                  style: TextStyle(
                    fontSize: 14.sp,
                  ),
                ),
              ),
               SizedBox(height: 20.h),
              const AppVerify(),
              const AppResentOtp(),

               SizedBox(height: 60.h),
              AppButton(
                title: 'Done',
                onPressed: () {
                  if (isComeSignUp) {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return SucessDialog(
                          isComeSignUp: isComeSignUp,
                        );
                      },
                    );
                  } else {
                    goTo(const CreatePasswordView());
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
