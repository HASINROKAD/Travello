import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:travello/core/utility/routes/routes.dart';

import 'package:travello/core/value/assets/image_assets.dart';
import 'package:travello/core/value/colors/colors.dart';
import 'package:travello/src/modules/login/login_controller.dart';
import 'package:travello/src/modules/register/register_controller.dart';

import 'package:travello/src/widgets/custom_text_field.dart';
import 'package:travello/src/widgets/primarybutton.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Center(
            child: Stack(
              alignment: Alignment.topCenter,
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 350,
                  padding: const EdgeInsets.fromLTRB(20, 155, 30, 40),
                  child: Column(
                    children: const [
                      Text(
                        'Get Started',
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        'by creating a free account.',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                ),

                Positioned(
                  top: 20,
                  left: 60,
                  child: SvgPicture.asset(
                    SvgImageAssets.combineSvg,
                    width: MediaQuery.of(context).size.width * .85,
                    height: MediaQuery.of(context).size.height * 0.3,
                    fit: BoxFit.contain,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 250, 20, 30),
                  child: Form(
                    key: controller.registerFormKey,
                    child: Column(
                      children: [
                        ///Full name Field
                        CustomTextField(
                          autovalidateMode: AutovalidateMode.disabled,
                          onChanged: (value) {
                            controller.name.value = value;
                          },
                          hintText: 'Full name',
                          controller: controller.nameController,
                          suffixIcon: Icon(
                            Icons.account_circle_outlined,
                            color: TColor.grey,
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Full name is required';
                            }
                            if (value.trim().length < 3) {
                              return 'Name must be at least 3 characters';
                            }
                            return null;
                          },
                        ),

                        ///Valid email field
                        CustomTextField(
                          autovalidateMode: AutovalidateMode.disabled,
                          hintText: 'Valid email',
                          onChanged: (value) {
                            controller.email.value = value;
                          },
                          controller: controller.emailController,
                          keyboardType: TextInputType.emailAddress,
                          suffixIcon: Icon(
                            Icons.email_outlined,
                            color: TColor.grey,
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Email is required';
                            }
                            if (!GetUtils.isEmail(value)) {
                              return 'Enter a valid email';
                            }
                            return null;
                          },
                        ),

                        ///phone Number field
                        CustomTextField(
                          autovalidateMode: AutovalidateMode.disabled,
                          onChanged: (value) {
                            controller.mobile.value = value;
                          },
                          hintText: 'Phone number',
                          controller: controller.phoneController,
                          keyboardType: TextInputType.phone,
                          suffixIcon: Icon(
                            Icons.phone_android_sharp,
                            color: TColor.grey,
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Phone number is required';
                            }
                            if (!GetUtils.isPhoneNumber(value)) {
                              return 'Enter a valid phone number';
                            }
                            if (value.length < 10) {
                              return 'Phone number must be 10 digits';
                            }
                            return null;
                          },
                        ),

                        ///password field
                        Obx(
                          () => CustomTextField(
                            autovalidateMode: AutovalidateMode.disabled,
                            onChanged: (value) {
                              controller.password.value = value;
                            },
                            hintText: 'Password',
                            controller: controller.passwordController,
                            obscureText: !controller.eyeToggle.value,
                            isPassword: true,
                            suffixIcon: IconButton(
                              icon: Icon(
                                controller.eyeToggle.value
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                color: TColor.grey,
                              ),
                              onPressed: controller.togglePasswordVisible,
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Password is required';
                              }
                              if (value.length < 6) {
                                return 'Password must be at least 6 characters';
                              }
                              if (!RegExp(r'[A-Z]').hasMatch(value)) {
                                return 'Add at least one uppercase letter';
                              }
                              if (!RegExp(r'[0-9]').hasMatch(value)) {
                                return 'Add at least one number';
                              }
                              return null;
                            },
                          ),
                        ),

                        ///check box line
                        Row(
                          children: [
                            Obx(
                              () => Checkbox(
                                value: controller.checkBoxVal.value,
                                onChanged: controller.toggleCheck,
                                activeColor: TColor.primary,
                              ),
                            ),
                            RichText(
                              text: TextSpan(
                                text: 'By checking the box you agree to our ',
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: Colors.black,
                                ),
                                children: [
                                  TextSpan(
                                    text: 'Terms',
                                    style: const TextStyle(
                                      color: TColor.primary,
                                      fontWeight: FontWeight.w500,
                                    ),

                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        // Navigate to Terms page
                                        if (kDebugMode) {
                                          print('Terms clicked');
                                        }
                                      },
                                  ),
                                  const TextSpan(
                                    text: ' and ',
                                    style: TextStyle(color: Colors.black),
                                  ),
                                  TextSpan(
                                    text: 'Conditions',
                                    style: const TextStyle(
                                      color: TColor.primary,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        // Navigate to Conditions page
                                        if (kDebugMode) {
                                          print('Conditions clicked');
                                        }
                                      },
                                  ),
                                  const TextSpan(
                                    text: '.',
                                    style: TextStyle(color: Colors.black),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 90),

                        ///next button here
                        PrimaryButton(
                          text: "Next",
                          icon: Icons.arrow_forward_ios_outlined,
                          onTap: controller.register,
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Already a member?"),
                            TextButton(
                              onPressed: () {
                                Get.find<LoginController>();
                                // Get.back();
                                Get.offNamed(AppRoutes.loginView);
                              },
                              child: Text(
                                "Log In",
                                style: TextStyle(color: TColor.primary),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
