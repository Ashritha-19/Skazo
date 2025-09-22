import 'package:get/get.dart';
import 'package:skazo/views/home_view.dart';
import 'package:skazo/views/profile_view.dart';
import 'package:skazo/views/settings_view.dart';


class AppRoutes {
  static const home = '/';
  static const settings = '/settings';
  static const profile = '/profile';

  static final routes = [
    GetPage(name: home, page: () => const HomeScreen()),
    GetPage(name: settings, page: () => const SettingsScreen()),
    GetPage(name: profile, page: () => const ProfileView()),
  ];
}
