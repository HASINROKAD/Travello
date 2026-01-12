import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travello/src/modules/home_view/home_view.dart';
import 'package:travello/src/modules/login/login_view.dart';
import 'package:travello/src/modules/onboarding/onboarding.dart';
import 'package:travello/src/modules/register/register_view.dart';
import 'package:travello/src/modules/splash_view/splash_view.dart';

class AppRoutes {
  static const String splashScreen = '/splash_screen';
  static const String homeView = '/home_view';
  static const String onBoarding = '/onboarding';
  static const String loginView = '/login_View';
  static const String registerView = '/register_View';
}

class AppPages {
  static GetPage<T> createPage<T>({
    required String name,
    required Widget page,
    // Bindings? binding,
  }) {
    return GetPage<T>(
      name: name,
      page: () => page,
      // binding: binding,
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 300),
      curve: Curves.fastLinearToSlowEaseIn,
    );
  }

  static List<GetPage<dynamic>> pages = <GetPage<dynamic>>[
    createPage(name: AppRoutes.splashScreen, page: SplashView()),
    createPage(name: AppRoutes.homeView, page: HomeView()),
    createPage(name: AppRoutes.onBoarding, page: Onboarding()),
    createPage(name: AppRoutes.loginView, page: LoginView()),
    createPage(name: AppRoutes.registerView, page: RegisterView()),
  ];
}
