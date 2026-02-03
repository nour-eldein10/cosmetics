import 'package:cosmetics/core/logic/api_client.dart';
import 'package:cosmetics/core/logic/navigation_helper.dart';
import 'package:cosmetics/views/home/pages/cartpage/utils/providers/Cart%20Service.dart';

import 'package:cosmetics/views/home/pages/cartpage/utils/providers/cart_provider.dart';
import 'package:cosmetics/views/home/pages/homepage/home_provider.dart';
import 'package:cosmetics/views/home/pages/homepage/home_service.dart';
import 'package:cosmetics/views/home/view.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const Cosmetics());
}

class Cosmetics extends StatelessWidget {
  const Cosmetics({super.key});

  @override
  Widget build(BuildContext context) {
    // Create Dio instance with same configuration as ApiClient
    final dio = Dio(
      BaseOptions(
        baseUrl: 'http://www.cosmatics.growfet.com',
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );
    
    // Create services
    final homeService = HomeService(dio: dio);
    final cartService = CartService(dio: dio);
    
    return ScreenUtilInit(
      minTextAdapt: true,
      splitScreenMode: true,
      designSize: const Size(390, 844),
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (context) => HomeProvider(homeService),
          ),
          ChangeNotifierProvider(
            create: (context) => CartProvider(),
          ),
        ],
        child: MaterialApp(
          navigatorKey: navKey,
          theme: ThemeData(
            textTheme: const TextTheme(
              bodyMedium: TextStyle(
                color: Color(0xff434C6D),
              ),
            ),
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xffD75D72),
            ),
            scaffoldBackgroundColor: const Color(0xffD9D9D9),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xffD75D72),
              ),
            ),
            inputDecorationTheme: InputDecorationTheme(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 0,
              ),
              suffixIconColor: const Color(0xff8E8EA9),
              labelStyle: const TextStyle(
                color: Color(0xff8E8EA9),
              ),
              hintStyle: const TextStyle(
                color: Color(0xff8E8EA9),
                fontSize: 12,
              ),
              floatingLabelStyle: const TextStyle(
                fontSize: 14,
              ),
              border: buildBorder(),
              enabledBorder: buildBorder(),
              focusedBorder: buildBorder(),
              errorStyle: const TextStyle(height: .1, fontSize: 12),
            ),
            filledButtonTheme: FilledButtonThemeData(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xffD75D72),
                fixedSize: const Size.fromHeight(65),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(60),
                ),
              ),
            ),
          ),
          debugShowCheckedModeBanner: false,
          home: const HomeView(),
        ),
      ),
    );
  }
}

OutlineInputBorder buildBorder() {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: const BorderSide(
      color: Color(0xff5a6690),
    ),
  );
}