import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:skazo/controllers/settings_controller.dart';
import 'package:skazo/routes/approutes.dart';


void main() {
  // registering the controller globally
  Get.put(SettingsController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final SettingsController ctrl = Get.find<SettingsController>();

    return Obx(() {
      final isDark = ctrl.theme.value == 'Dark';

      return OverlaySupport.global(
        child: GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: "Personal Settings App",

          //  Light Theme
          theme: ThemeData(
            brightness: Brightness.light,
            primaryColor: Colors.blue,
            scaffoldBackgroundColor: Colors.white,
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              elevation: 0,
            ),
            textTheme: const TextTheme(
              bodyMedium: TextStyle(color: Colors.black),
            ),
          ),

          //  Dark Theme
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            primaryColor: Colors.blue,
            scaffoldBackgroundColor: Colors.black,
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              elevation: 0,
            ),
            textTheme: const TextTheme(
              bodyMedium: TextStyle(color: Colors.white),
            ),
          ),

          //  Switch the themeModeautomatically
          themeMode: isDark ? ThemeMode.dark : ThemeMode.light,

          initialRoute: AppRoutes.home,
          getPages: AppRoutes.routes,

          //  Ensures background adapts globally
          builder: (context, child) {
            return Container(
              color: Theme.of(context).scaffoldBackgroundColor,
              child: child!,
            );
          },
        ),
      );
    });
  }
}
