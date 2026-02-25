import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../home/views/common_drawer.dart';
import '../../auth/controllers/auth_controller.dart';

class ProfileView extends GetView<AuthController> {
  const ProfileView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const CommonDrawer(),
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              child: Icon(Icons.person, size: 50),
            ),
            const SizedBox(height: 20),
            Obx(() => Text(
                  'Email: ${controller.user.value?.email ?? "Guest"}',
                  style: const TextStyle(fontSize: 18),
                )),
            const SizedBox(height: 10),
            Obx(() => Text(
                  'Role: ${controller.isAdmin.value ? "Admin" : "Member"}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blue),
                )),
             const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => controller.makeMeAdmin(),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              child: const Text('Make Me Admin (Dev)'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => controller.logout(),
              child: const Text('Logout'),
            )
          ],
        ),
      ),
    );
  }
}
