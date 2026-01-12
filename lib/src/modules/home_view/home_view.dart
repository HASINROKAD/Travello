import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:travello/core/value/assets/image_assets.dart';
import 'package:travello/core/value/colors/colors.dart';
import 'package:travello/src/modules/home_view/home_controller.dart';
import 'package:travello/src/widgets/custom_list_tile.dart';
import 'package:travello/src/widgets/primarybutton.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 10.0),
                child: SvgPicture.asset(
                  SvgImageAssets.welcomeCatSvg,
                  width: MediaQuery.of(context).size.width * 0.9,
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: 10),
              CustomListTile(
                leading: Icon(Icons.person),
                title: Text('Name'),
                subtitle: Text(controller.name),
              ),
              CustomListTile(
                leading: Icon(Icons.phone),
                title: Text('Phone Number'),
                subtitle: Text(controller.mobile),
              ),
              CustomListTile(
                leading: Icon(Icons.email),
                title: Text('Email'),
                subtitle: Text(controller.email),
              ),
              SizedBox(height: 20),
              PrimaryButton(
                text: "Log Out",
                onTap: () {
                  Get.defaultDialog(
                    title: '',
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    titlePadding: EdgeInsets.zero,
                    radius: 16,
                    content: Column(
                      children: [
                        Container(
                          height: 56,
                          width: 56,
                          decoration: BoxDecoration(
                            color: TColor.primary.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.logout_rounded,
                            color: TColor.primary,
                            size: 30,
                          ),
                        ),

                        const SizedBox(height: 8),
                        const Text(
                          'Are you sure you want to log out?',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                        const SizedBox(height: 24),

                        /// Buttons
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => Get.back(),
                                style: OutlinedButton.styleFrom(
                                  side: BorderSide(color: TColor.primary),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: const Text(
                                  'Cancel',
                                  style: TextStyle(color: TColor.grey),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  controller.logOut();
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: TColor.primary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: const Text(
                                  'Logout',
                                  style: TextStyle(color: TColor.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
