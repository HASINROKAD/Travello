import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travello/core/utility/routes/routes.dart';
import 'package:travello/src/modules/register/register_hive_service.dart';

class RegisterController extends GetxController {
  final hiveService = RegisterHiveService();

  final RxString name = ''.obs;
  final RxString email = ''.obs;
  final RxString mobile = ''.obs;
  final RxString password = ''.obs;

  RxBool checkBoxVal = false.obs;
  RxBool eyeToggle = false.obs;

  final registerFormKey = GlobalKey<FormState>();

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

  void register() {
    if (!checkBoxVal.value) {
      Get.snackbar('Terms Required', 'Please accept Terms & Conditions');
      return;
    }
    if (registerFormKey.currentState!.validate()) {
      hiveService.saveUser(
        name: name.value,
        mobile: mobile.value,
        email: email.value,
        password: password.value,
      );
      // ✅ Proceed with API / Navigation
      debugPrint('Register Success');
      Get.offNamed(AppRoutes.loginView);
    }
  }

  void loadUserData() {
    name.value = hiveService.name;
    email.value = hiveService.email;
    mobile.value = hiveService.mobile;
    password.value = hiveService.password;

    // show in text fields
    nameController.text = name.value;
    emailController.text = email.value;
    phoneController.text = mobile.value;
    passwordController.text = password.value;
  }

  // Controllers
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController nameController;
  late TextEditingController phoneController;

  void initilizeController() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    nameController = TextEditingController();
    phoneController = TextEditingController();
  }

  void disposeController() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    phoneController.dispose();
  }

  @override
  void onClose() {
    disposeController();
    super.onClose();
  }
}
