import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:travello/core/value/assets/image_assets.dart';
import 'package:travello/core/value/colors/colors.dart';
import 'package:travello/src/modules/splash_view/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    return Scaffold(
      backgroundColor: TColor.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(SvgImageAssets.splashScreenSvg),

            const SizedBox(height: 80),

            Obx(
              () => Visibility(
                visible: controller.showLoader.value,
                child: AnimatedOpacity(
                  opacity: controller.showLoader.value ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 600),
                  child: const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    strokeWidth: 4.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
