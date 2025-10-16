import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../core/constants/ui_constants.dart';
import '../../data/repositories/auth_repository.dart';
import 'login_screen.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authRepository = AuthRepository();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.lock),
            title: const Text('Change Password'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _showChangePasswordDialog(context, authRepository),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: UIConstants.errorColor),
            title: const Text('Logout', style: TextStyle(color: UIConstants.errorColor)),
            onTap: () => _showLogoutDialog(context, authRepository),
          ),
        ],
      ),
    );
  }

  void _showChangePasswordDialog(BuildContext context, AuthRepository repository) {
    final oldPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();
    bool showOldPassword = false;
    bool showNewPassword = false;
    bool showConfirmPassword = false;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Change Password'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: oldPasswordController,
                  obscureText: !showOldPassword,
                  decoration: InputDecoration(
                    labelText: 'Old Password',
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(showOldPassword ? Icons.visibility : Icons.visibility_off),
                      onPressed: () => setState(() => showOldPassword = !showOldPassword),
                    ),
                  ),
                ),
                const SizedBox(height: UIConstants.paddingMedium),
                TextField(
                  controller: newPasswordController,
                  obscureText: !showNewPassword,
                  decoration: InputDecoration(
                    labelText: 'New Password',
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(showNewPassword ? Icons.visibility : Icons.visibility_off),
                      onPressed: () => setState(() => showNewPassword = !showNewPassword),
                    ),
                  ),
                ),
                const SizedBox(height: UIConstants.paddingMedium),
                TextField(
                  controller: confirmPasswordController,
                  obscureText: !showConfirmPassword,
                  decoration: InputDecoration(
                    labelText: 'Confirm Password',
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(showConfirmPassword ? Icons.visibility : Icons.visibility_off),
                      onPressed: () => setState(() => showConfirmPassword = !showConfirmPassword),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (oldPasswordController.text.isEmpty ||
                    newPasswordController.text.isEmpty ||
                    confirmPasswordController.text.isEmpty) {
                  Fluttertoast.showToast(msg: 'Please fill all fields');
                  return;
                }
                if (newPasswordController.text != confirmPasswordController.text) {
                  Fluttertoast.showToast(msg: 'Passwords do not match');
                  return;
                }
                try {
                  await repository.changePassword(
                    oldPasswordController.text,
                    newPasswordController.text,
                  );
                  Get.back();
                  Fluttertoast.showToast(msg: 'Password changed successfully');
                } catch (e) {
                  Fluttertoast.showToast(msg: 'Failed to change password');
                }
              },
              child: const Text('Change'),
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, AuthRepository repository) {
    Get.dialog(
      AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              await repository.logout();
              Get.offAll(() => const LoginScreen());
              Fluttertoast.showToast(msg: 'Logged out successfully');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: UIConstants.errorColor,
              foregroundColor: Colors.white,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}