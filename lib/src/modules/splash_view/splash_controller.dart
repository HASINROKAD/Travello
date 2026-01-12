import 'package:get/get.dart';
import 'package:travello/core/utility/local/shared_preferance.dart';
import 'package:travello/core/utility/routes/routes.dart';

class SplashController extends GetxController {
  final sessionService = Sharedpreferance();

  final RxBool showLoader = false.obs;

  @override
  void onInit() {
    super.onInit();
    handleNavigation();
  }

  void handleNavigation() async {
    try {
      await Future.delayed(Duration(seconds: 1));
      showLoader.value = true;
      await Future.delayed(Duration(seconds: 3));
      final isOnboardingSeen = await sessionService.isOnboardingSeen();
      final isLogin = await sessionService.isLoggedIn();

      if (!isOnboardingSeen) {
        // First time open
        Get.offAllNamed(AppRoutes.onBoarding);
      } else if (isLogin) {
        // Returning logged-in user
        Get.offAllNamed(AppRoutes.homeView);
      } else {
        // Returning but not logged in
        Get.offAllNamed(AppRoutes.loginView);
      }
    } catch (e) {
      print('something went wrong');
    } finally {
      showLoader.value = false;
    }
  }
}
