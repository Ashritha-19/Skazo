import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skazo/controllers/settings_controller.dart';
import 'package:skazo/routes/approutes.dart';

class HomeScreen extends StatelessWidget {
  final String logoPath;
  const HomeScreen({Key? key, this.logoPath = 'assets/logo.png'})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final SettingsController ctrl = Get.find<SettingsController>();

    return Obx(() {
      final isDark = ctrl.theme.value == 'Dark';
      return Scaffold(
        backgroundColor: isDark ? Colors.black : Colors.white,
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.white,
                              boxShadow: const [
                                BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 8,
                                    offset: Offset(0, 4))
                              ],
                              image: DecorationImage(
                                  image: AssetImage(logoPath),
                                  fit: BoxFit.cover))),
                      const SizedBox(height: 24),
                      Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 8),
                          decoration: BoxDecoration(
                              color: Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(30)),
                          child: Row(mainAxisSize: MainAxisSize.min, children: [
                            const Icon(Icons.settings,
                                color: Colors.blue, size: 18),
                            const SizedBox(width: 6),
                            Text("Personal Settings",
                                style: GoogleFonts.instrumentSans(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.blue))
                          ])),
                      const SizedBox(height: 24),
                      RichText(
                          text: TextSpan(
                              style: GoogleFonts.inter(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? Colors.white : Colors.black),
                              children: [
                            const TextSpan(text: "Hello, "),
                            TextSpan(
                                text: ctrl.username.value,
                                style: GoogleFonts.inter(
                                    color: Colors.blueAccent)),
                            const TextSpan(text: "!")
                          ])),
                      const SizedBox(height: 8),
                      Text("Welcome back!\nCustomize your app experience",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                              fontSize: 12,
                              color: isDark
                                  ? Colors.grey.shade300
                                  : Colors.grey.shade700)),
                      const SizedBox(height: 32),
                    ]),
              ),
            ),
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
            currentIndex: 0,
            selectedItemColor: Colors.blueAccent,
            unselectedItemColor: Colors.grey,
            onTap: (index) {
              if (index == 1) Get.toNamed(AppRoutes.settings);
              if (index == 2) Get.toNamed(AppRoutes.profile);
            },
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.settings), label: "Settings"),
              BottomNavigationBarItem(
                  icon: Icon(Icons.person_outline), label: "Profile")
            ]),
      );
    });
  }
}
