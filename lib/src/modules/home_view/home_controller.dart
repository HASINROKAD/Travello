import 'package:get/get.dart';
import 'package:travello/core/utility/local/shared_preferance.dart';
import 'package:travello/core/utility/routes/routes.dart';

import 'package:travello/src/modules/register/register_hive_service.dart';

class HomeController extends GetxController {
  final hiveService = RegisterHiveService();
  final sessionService = Sharedpreferance();

  late String name;
  late String email;
  late String mobile;

  @override
  void onInit() {
    name = hiveService.name;
    email = hiveService.email;
    mobile = hiveService.mobile;
    super.onInit();
  }

  Future<void> logOut() async {
    await hiveService.clearUser();

    await sessionService.logOutKey();

    Get.offAllNamed(AppRoutes.loginView);

    Get.snackbar("Logged Out", 'You have been logged out successfully');
  }
}
