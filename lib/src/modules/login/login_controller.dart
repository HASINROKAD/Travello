import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travello/core/utility/local/shared_preferance.dart';
import 'package:travello/core/utility/routes/routes.dart';

import 'package:travello/src/modules/register/register_hive_service.dart';

class LoginController extends GetxController {
  final hiveService = RegisterHiveService();
  final loginSessionService = Sharedpreferance();

  final email = ''.obs;
  final password = ''.obs;

  RxBool checkBoxVal = false.obs;
  RxBool eyeToggle = false.obs;

  final formKey = GlobalKey<FormState>();

  @override
  void onInit() {
    initilizeController();
    super.onInit();
  }

  void toggleCheck(bool? checkVal) {
    checkBoxVal.value = checkVal ?? false;
  }

  void togglePasswordVisible() {
    eyeToggle.value = !eyeToggle.value;
  }

  void login() async {
    if (!checkBoxVal.value) {
      Get.snackbar('You Forgot something!!', 'Please accept Remember Me');
      return;
    }

    if (email.value == hiveService.email &&
        password.value == hiveService.password) {
      print(email);
      print(password);
      await loginSessionService.saveLoginSession(true);
      Get.offNamed(AppRoutes.homeView);
      print("Email: ${emailController.text}");
      print("Password: ${passwordController.text}");
    } else {
      print("email not found in local");
      Get.snackbar('failed', 'Something went wrong');
    }
  }

  // Controllers
  late TextEditingController emailController;
  late TextEditingController passwordController;

  void initilizeController() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  void disposeController() {
    emailController.dispose();
    passwordController.dispose();
  }

  // @override
  // void onClose() {
  //   disposeController();
  //   super.onClose();
  // }

  @override
  void dispose() {
    super.dispose();
    disposeController();
  }
}
