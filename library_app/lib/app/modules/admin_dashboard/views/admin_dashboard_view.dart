import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../auth/controllers/auth_controller.dart';
import '../controllers/admin_dashboard_controller.dart';
import 'book_list_view.dart';
import 'member_list_view.dart';
import 'transaction_list_view.dart';
import 'dashboard_overview.dart';

// ── Design tokens ──────────────────────────────────────────────────
const _kBg = Color(0xFF0F0F1A);           // near-black background
const _kSurface = Color(0xFF1A1A2E);      // card / drawer background
const _kAccent = Color(0xFF7C3AED);       // vivid violet
const _kAccent2 = Color(0xFF2563EB);      // royal blue
const _kTextHigh = Color(0xFFF0F0FF);     // high-emphasis text
const _kTextMid = Color(0xFF9999BB);      // mid-emphasis label

class AdminDashboardView extends GetView<AdminDashboardController> {
  const AdminDashboardView({Key? key}) : super(key: key);

  static const List<_NavItem> _navItems = [
    _NavItem(icon: Icons.dashboard_outlined, activeIcon: Icons.dashboard_rounded, label: 'Overview'),
    _NavItem(icon: Icons.auto_stories_outlined, activeIcon: Icons.auto_stories, label: 'Books'),
    _NavItem(icon: Icons.people_outline, activeIcon: Icons.people_alt_rounded, label: 'Members'),
    _NavItem(icon: Icons.swap_horiz_outlined, activeIcon: Icons.compare_arrows_rounded, label: 'Circulation'),
  ];

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: _buildAppBar(context),
      drawer: _buildDrawer(context, authController),
      body: Obx(() {
        switch (controller.tabIndex.value) {
          case 0: return const DashboardOverview();
          case 1: return const BookListView();
          case 2: return const MemberListView();
          case 3: return const TransactionListView();
          default: return const DashboardOverview();
        }
      }),
    );
  }

  // ── AppBar ────────────────────────────────────────────────────────
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(64),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [_kBg, _kSurface],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          boxShadow: [
            BoxShadow(color: Color(0x44000000), blurRadius: 12, offset: Offset(0, 4)),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              children: [
                // Hamburger
                Builder(builder: (context) => IconButton(
                  icon: const Icon(Icons.menu_rounded, color: _kTextHigh),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                )),
                const SizedBox(width: 4),
                // Title
                Expanded(
                  child: Obx(() => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _navItems[controller.tabIndex.value].label,
                        style: const TextStyle(
                          color: _kTextHigh,
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                          letterSpacing: 0.3,
                        ),
                      ),
                      const Text(
                        'Library Admin',
                        style: TextStyle(color: _kTextMid, fontSize: 11),
                      ),
                    ],
                  )),
                ),
                // Notification bell
                Container(
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.07),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.notifications_outlined, color: _kTextMid, size: 22),
                    onPressed: () {},
                  ),
                ),
                // Avatar
                Container(
                  margin: const EdgeInsets.only(right: 12),
                  width: 36, height: 36,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [_kAccent, _kAccent2],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.person, color: Colors.white, size: 20),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Drawer ────────────────────────────────────────────────────────
  Widget _buildDrawer(BuildContext context, AuthController authController) {
    return Drawer(
      backgroundColor: _kBg,
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF6D28D9), Color(0xFF2563EB)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Logo / Avatar
                  Container(
                    width: 52, height: 52,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.white.withOpacity(0.3), width: 1.5),
                    ),
                    child: const Icon(Icons.auto_stories_rounded, color: Colors.white, size: 28),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Library Admin',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.4,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Obx(() => Text(
                    authController.user.value?.email ?? 'admin@library.com',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 12,
                    ),
                    overflow: TextOverflow.ellipsis,
                  )),
                  const SizedBox(height: 12),
                  // Admin badge
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.verified_rounded, color: Colors.white, size: 12),
                        SizedBox(width: 5),
                        Text('Verified Admin', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // Section Label
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
              child: Text('NAVIGATION', style: TextStyle(
                color: _kTextMid.withOpacity(0.6),
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.4,
              )),
            ),

            // Nav Items
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                itemCount: _navItems.length,
                itemBuilder: (context, index) {
                  final item = _navItems[index];
                  return Obx(() {
                    final selected = controller.tabIndex.value == index;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: _DrawerTile(
                        item: item,
                        selected: selected,
                        onTap: () {
                          controller.changeTab(index);
                          Navigator.of(context).pop();
                        },
                      ),
                    );
                  });
                },
              ),
            ),

            // Divider
            Divider(color: Colors.white.withOpacity(0.07), height: 1),

            // Logout
            Padding(
              padding: const EdgeInsets.all(12),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    Navigator.of(context).pop();
                    Get.defaultDialog(
                      title: 'Logout',
                      middleText: 'Are you sure you want to logout?',
                      textConfirm: 'Yes',
                      textCancel: 'No',
                      confirmTextColor: Colors.white,
                      onConfirm: () {
                        authController.logout();
                        Get.back();
                      },
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.redAccent.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.redAccent.withOpacity(0.2)),
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.logout_rounded, color: Colors.redAccent, size: 20),
                        SizedBox(width: 12),
                        Text('Logout', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w600, fontSize: 15)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }
}

// ── Drawer Tile Widget ────────────────────────────────────────────
class _DrawerTile extends StatelessWidget {
  final _NavItem item;
  final bool selected;
  final VoidCallback onTap;
  const _DrawerTile({required this.item, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 16),
          decoration: BoxDecoration(
            gradient: selected
                ? const LinearGradient(
                    colors: [Color(0x337C3AED), Color(0x332563EB)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  )
                : null,
            borderRadius: BorderRadius.circular(12),
            border: selected
                ? Border.all(color: _kAccent.withOpacity(0.35), width: 1)
                : null,
          ),
          child: Row(
            children: [
              Icon(
                selected ? item.activeIcon : item.icon,
                color: selected ? _kAccent : _kTextMid,
                size: 21,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  item.label,
                  style: TextStyle(
                    color: selected ? _kTextHigh : _kTextMid,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                    fontSize: 15,
                  ),
                ),
              ),
              if (selected)
                Container(
                  width: 6, height: 6,
                  decoration: const BoxDecoration(
                    color: _kAccent,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Data ──────────────────────────────────────────────────────────
class _NavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  const _NavItem({required this.icon, required this.activeIcon, required this.label});
}
