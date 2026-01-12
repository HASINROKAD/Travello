import 'package:get/get.dart';
import 'package:travello/src/modules/home_view/home_controller.dart';
import 'package:travello/src/modules/login/login_controller.dart';
import 'package:travello/src/modules/register/register_controller.dart';
import 'package:travello/src/modules/splash_view/splash_controller.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoginController(), fenix: true);
    Get.lazyPut(() => RegisterController(), fenix: true);
    Get.lazyPut(() => SplashController(), fenix: true);
    Get.lazyPut(() => HomeController(), fenix: true);
  }
}
