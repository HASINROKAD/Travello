import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:travello/core/utility/routes/routes.dart';

import 'package:travello/core/value/assets/image_assets.dart';
import 'package:travello/core/value/colors/colors.dart';
import 'package:travello/src/modules/login/login_controller.dart';
import 'package:travello/src/widgets/custom_text_field.dart';
import 'package:travello/src/widgets/primarybutton.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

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
                  padding: const EdgeInsets.fromLTRB(20, 170, 30, 40),
                  child: Column(
                    children: [
                      const Text(
                        'Welcome Back',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'sign in to access your account',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[600],
                          height: 2,
                        ),
                      ),
                    ],
                  ),
                ),

                Positioned(
                  top: 30,
                  left: 60,
                  child: SvgPicture.asset(
                    SvgImageAssets.combineSvg,
                    width: MediaQuery.of(context).size.width * .85,
                    height: MediaQuery.of(context).size.height * 0.3,
                    fit: BoxFit.contain,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 350, 20, 30),
                  child: Form(
                    key: controller.formKey,
                    child: Column(
                      children: [
                        CustomTextField(
                          onChanged: (value) {
                            controller.email.value = value;
                          },
                          controller: controller.emailController,
                          hintText: 'Enter your email',
                          keyboardType: TextInputType.emailAddress,
                          suffixIcon: Icon(
                            Icons.email_outlined,
                            color: TColor.grey,
                          ),
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          validator: (val) {
                            if (val == null || val.isEmpty) {
                              return 'Email is required';
                            }
                            if (!GetUtils.isEmail(val)) {
                              return 'Enter a valid email';
                            }
                            return null;
                          },
                        ),

                        Obx(
                          () => CustomTextField(
                            onChanged: (value) {
                              controller.password.value = value;
                            },
                            controller: controller.passwordController,
                            hintText: 'Password',
                            isPassword: true,
                            obscureText: !controller.eyeToggle.value,
                            suffixIcon: IconButton(
                              onPressed: controller.togglePasswordVisible,
                              icon: Icon(
                                controller.eyeToggle.value
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                color: TColor.grey,
                              ),
                            ),
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            validator: (val) {
                              if (val == null || val.isEmpty) {
                                return 'Password is required';
                              }
                              if (val.length < 6) {
                                return 'Password must be at least 6 characters';
                              }
                              return null;
                            },
                          ),
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Obx(
                                  () => Checkbox(
                                    value: controller.checkBoxVal.value,
                                    onChanged: controller.toggleCheck,
                                    activeColor: TColor.primary,
                                  ),
                                ),
                                Text(
                                  'Remember me',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: TColor.grey,
                                  ),
                                ),
                              ],
                            ),
                            TextButton(
                              onPressed: () {},
                              child: Text(
                                'Forgot password ?',
                                style: TextStyle(color: TColor.primary),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 120),

                        PrimaryButton(
                          text: "Next",
                          icon: Icons.arrow_forward_ios_outlined,
                          onTap: () {
                            controller.login();
                          },
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("New Member?"),
                            TextButton(
                              onPressed: () {
                                Get.offAllNamed(AppRoutes.registerView);
                              },
                              child: Text(
                                "Register Now",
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
