// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skazo/controllers/settings_controller.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late final SettingsController ctrl;
  late final TextEditingController _usernameController;

  @override
  void initState() {
    super.initState();
    ctrl = Get.find<SettingsController>();
    _usernameController = TextEditingController(text: ctrl.username.value);
    ever(ctrl.username, (_) => _usernameController.text = ctrl.username.value);
  }

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).textTheme.bodyMedium?.color;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor),
          onPressed: () => Get.back(),
        ),
        title: Text(
          "Settings",
          style: GoogleFonts.inter(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          _buildCard(
            context,
            title: "Username",
            subtitle: "Enter your username",
            child: Row(children: [
              Expanded(
                child: TextField(
                  controller: _usernameController,
                  style: GoogleFonts.inter(fontSize: 16, color: textColor),
                  decoration: InputDecoration(
                    labelText: "Username",
                    labelStyle: GoogleFonts.instrumentSans(
                        color: textColor?.withOpacity(0.7), fontSize: 14),
                    border: const OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              IconButton(
                icon: const Icon(Icons.save, color: Colors.blue),
                onPressed: () async {
                  final val = _usernameController.text.trim();
                  await ctrl.updateUsername(val);
                },
              ),
            ]),
          ),
          const SizedBox(height: 16),
          _buildCard(
            context,
            title: "Dark Mode",
            subtitle: "Toggle between light and dark themes",
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(children: [
                    const Icon(Icons.wb_sunny, color: Colors.amber),
                    const SizedBox(width: 8),
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(() => Text(
                              ctrl.theme.value == 'Dark'
                                  ? "Dark Mode"
                                  : "Light Mode",
                              style: GoogleFonts.inter(
                                  fontSize: 16, color: textColor))),
                          Obx(() => Text("Current theme: ${ctrl.theme.value}",
                              style: GoogleFonts.inter(
                                  fontSize: 14,
                                  color: textColor?.withOpacity(0.7)))),
                        ]),
                  ]),
                  Obx(() => Switch(
                      value: ctrl.theme.value == 'Dark',
                      activeColor: Colors.blue,
                      onChanged: (v) async {
                        await ctrl.updateTheme(v);
                      })),
                ]),
          ),
          const SizedBox(height: 16),
          _buildCard(
            context,
            title: "Language",
            subtitle: "Choose your preferred language",
            child: Row(children: [
              const Icon(Icons.language, color: Colors.blue),
              const SizedBox(width: 8),
              Expanded(
                child: Obx(() => DropdownButtonFormField<String>(
                      value: ctrl.language.value,
                      items: ctrl.languages
                          .map((lang) => DropdownMenuItem(
                              value: lang,
                              child: Text(lang,
                                  style: GoogleFonts.inter(
                                      fontSize: 16, color: textColor))))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          ctrl.updateLanguage(value);
                        }
                      },
                      decoration: InputDecoration(
                        labelText: "Language",
                        labelStyle: GoogleFonts.instrumentSans(
                            color: textColor?.withOpacity(0.7), fontSize: 14),
                        border: const OutlineInputBorder(),
                      ),
                    )),
              ),
            ]),
          ),
          const SizedBox(height: 16),
          _buildCard(
            context,
            title: "Notifications",
            subtitle: "Enable or Disable notifications",
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(children: [
                    const Icon(Icons.notifications, color: Colors.blue),
                    const SizedBox(width: 8),
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Notifications",
                              style: GoogleFonts.inter(
                                  fontSize: 12, color: textColor)),
                          Obx(() => Text(
                              ctrl.notificationsEnabled.value
                                  ? "Enabled"
                                  : "Disabled",
                              style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: textColor?.withOpacity(0.7)))),
                        ]),
                  ]),
                  Obx(() => Switch(
                      value: ctrl.notificationsEnabled.value,
                      activeColor: Colors.blue,
                      onChanged: (v) async {
                        await ctrl.toggleNotifications(v);
                      })),
                ]),
          ),
        ]),
      ),
    );
  }

  Widget _buildCard(BuildContext context,
      {required String title,
      required String subtitle,
      required Widget child}) {
    final textColor = Theme.of(context).textTheme.bodyMedium?.color;
    final subtitleColor = textColor?.withOpacity(0.6);

    return Card(
      color: Theme.of(context).cardColor,
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: subtitleColor ?? Colors.grey),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: GoogleFonts.inter(
                      color: textColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(subtitle,
                  style: GoogleFonts.inter(
                      color: subtitleColor,
                      fontSize: 12,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              child,
            ]),
      ),
    );
  }
}
