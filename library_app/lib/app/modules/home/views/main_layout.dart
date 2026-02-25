import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:library_app/app/modules/home/views/home_view.dart';
import 'package:library_app/app/modules/profile/views/profile_view.dart';
import 'package:library_app/app/modules/search/views/search_view.dart';
import 'package:library_app/app/modules/home/views/transaction_history_view.dart';
import 'package:library_app/app/modules/home/views/about_us_view.dart';
import 'package:library_app/app/modules/home/views/common_drawer.dart';
import '../../auth/controllers/auth_controller.dart';
import '../controllers/main_controller.dart';

class MainLayout extends GetView<MainController> {
  const MainLayout({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();

    return Scaffold(
      drawer: const CommonDrawer(),
      body: Obx(() => IndexedStack(
        index: controller.currentIndex.value,
        children: const [
          HomeView(),
          SearchView(),
          TransactionHistoryView(),
          ProfileView(),
        ],
      )),
      bottomNavigationBar: Obx(() => BottomNavigationBar(
        currentIndex: controller.currentIndex.value,
        onTap: controller.changeTabIndex,
        selectedItemColor: const Color(0xFF6A11CB),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      )),
    );
  }
}
