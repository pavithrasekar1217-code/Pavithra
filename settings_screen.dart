import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notifications = true;

  void showDetails(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Account Settings'),
            subtitle: const Text('View account details'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => showDetails(
              'Account Settings',
              'Name: Pavithra\nEmail: User Account\nAccount Type: Fitness Member',
            ),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.notifications),
            title: const Text('Notifications'),
            subtitle: const Text('Enable or disable notifications'),
            value: notifications,
            onChanged: (value) => setState(() => notifications = value),
          ),
          ListTile(
            leading: const Icon(Icons.palette),
            title: const Text('App Theme'),
            subtitle: const Text('Theme options'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => showDetails('App Theme', 'Light Mode is currently enabled.'),
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('About FitPulse'),
            subtitle: const Text('App information'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => showDetails(
              'About FitPulse',
              'FitPulse is a fitness tracking application.\nVersion: 1.0.0\nDeveloped using Flutter.',
            ),
          ),
        ],
      ),
    );
  }
}
