// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skazo/controllers/settings_controller.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({Key? key}) : super(key: key);

  Widget _buildInfoCard(BuildContext context,
      {required IconData icon,
      required String title,
      required String subtitle,
      required String value}) {
    final textColor = Theme.of(context).textTheme.bodyMedium?.color;
    final cardColor = Theme.of(context).cardColor;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 0,
      color: cardColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        child: Row(
          children: [
            Icon(icon, color: Colors.blueAccent, size: 26),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: GoogleFonts.nunito(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: textColor)),
                  const SizedBox(height: 4),
                  Text(subtitle,
                      style: GoogleFonts.inter(
                          color: textColor?.withOpacity(0.6), fontSize: 14)),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.grey.shade800
                    : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(value,
                  style: GoogleFonts.instrumentSans(
                      fontSize: 13, fontWeight: FontWeight.w500, color: textColor)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final settingsController = Get.find<SettingsController>();
    final bgColor = Theme.of(context).scaffoldBackgroundColor;
    final textColor = Theme.of(context).textTheme.bodyMedium?.color;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor),
          onPressed: () => Get.back(),
        ),
        title: Text("Profile",
            style: GoogleFonts.nunito(
                color: textColor, fontWeight: FontWeight.bold, fontSize: 20)),
      ),
      body: Obx(() {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 0,
                color: Theme.of(context).cardColor,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 64),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundColor:
                            Colors.blueAccent.withOpacity(0.15),
                        child: const Icon(Icons.person,
                            color: Colors.blueAccent, size: 50),
                      ),
                      const SizedBox(height: 12),
                      Text(settingsController.username.value,
                          style: GoogleFonts.nunito(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: textColor)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              _buildInfoCard(context,
                  icon: Icons.wb_sunny_outlined,
                  title: "Theme",
                  subtitle: "Current theme",
                  value: settingsController.theme.value),
              _buildInfoCard(context,
                  icon: Icons.language,
                  title: "Language",
                  subtitle: "Current language",
                  value: settingsController.language.value),
              _buildInfoCard(context,
                  icon: Icons.person_outline,
                  title: "Username",
                  subtitle: "Display name",
                  value: settingsController.username.value),
              _buildInfoCard(context,
                  icon: Icons.notifications_outlined,
                  title: "Notifications",
                  subtitle: "Status",
                  value: settingsController.notificationsEnabled.value
                      ? "Enabled"
                      : "Disabled"),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => Get.toNamed('/settings'),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12))),
                  icon: const Icon(Icons.settings, size: 30),
                  label: Text("Go to Settings",
                      style: GoogleFonts.nunitoSans(
                          fontSize: 16, fontWeight: FontWeight.w600)),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      }),
    );
  }
}
