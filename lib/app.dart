import 'package:aurakart/bindings/general_bindings.dart';
import 'package:aurakart/features/authentication/screens/splash/animated_splash.dart';
import 'package:aurakart/routes/app_routes.dart';
import 'package:aurakart/utils/constants/colors.dart';
import 'package:aurakart/utils/loaders/circular_loader.dart';
import 'package:aurakart/utils/theme/theme.dart';
import 'package:aurakart/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: ATexts.appName,
      themeMode: ThemeMode.system,
      theme: AAppTheme.lightTheme,
      darkTheme: AAppTheme.darkTheme,
      initialBinding: GeneralBindings(),
      home: const AnimatedSplashScreen(),
      getPages: AppRoutes.pages,
    );
  }
}
