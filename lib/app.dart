import 'package:e_commerce/features/authenticatation/screens/onboard/onboarding_screen.dart';
import 'package:e_commerce/features/authenticatation/screens/login/login_page.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce/util/theme/theme.dart';
import 'package:get/get.dart';


class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: TAppTheme.lightTheme,
      darkTheme: TAppTheme.darkTheme,
      home: OnboardingScreen(),
    );
  }
}

