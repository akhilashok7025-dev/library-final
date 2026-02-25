import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../auth/controllers/auth_controller.dart';
import '../controllers/main_controller.dart';
import 'about_us_view.dart';

class CommonDrawer extends StatelessWidget {
  const CommonDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final mainController = Get.find<MainController>();

    const navItems = [
      _NavItem(icon: Icons.home_rounded,   label: 'Home',    tab: 0),
      _NavItem(icon: Icons.search_rounded,  label: 'Search',  tab: 1),
      _NavItem(icon: Icons.person_rounded,  label: 'Profile', tab: 2),
    ];

    return Drawer(
      backgroundColor: const Color(0xFF0F0F1A),
      child: SafeArea(
        child: Column(
          children: [
            // ── Header ────────────────────────────────────────
            Obx(() {
              final user = authController.user.value;
              final name = user?.email?.split('@')[0].capitalizeFirst ?? 'Reader';
              final email = user?.email ?? '';
              return Container(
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
                    // Avatar
                    Container(
                      width: 54, height: 54,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white.withOpacity(0.3), width: 1.5),
                      ),
                      child: Center(
                        child: Text(
                          name.isNotEmpty ? name[0].toUpperCase() : 'U',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(name, style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    )),
                    const SizedBox(height: 3),
                    Text(email, style: GoogleFonts.poppins(
                      color: Colors.white.withOpacity(0.65),
                      fontSize: 12,
                    ), overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 12),
                    // Member badge
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.18),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.library_books_rounded, color: Colors.white, size: 12),
                          const SizedBox(width: 5),
                          Text('Library Member', style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          )),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),

            const SizedBox(height: 8),

            // Section label
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
              child: Text('MENU', style: GoogleFonts.poppins(
                color: Colors.white.withOpacity(0.3),
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.4,
              )),
            ),

            // Nav items
            ...navItems.map((item) => Obx(() {
              final selected = mainController.currentIndex.value == item.tab;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      mainController.changeTabIndex(item.tab);
                      Get.back();
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 16),
                      decoration: BoxDecoration(
                        gradient: selected
                            ? const LinearGradient(
                                colors: [Color(0x337C3AED), Color(0x332563EB)],
                              )
                            : null,
                        borderRadius: BorderRadius.circular(12),
                        border: selected
                            ? Border.all(color: const Color(0xFF7C3AED).withOpacity(0.35))
                            : null,
                      ),
                      child: Row(
                        children: [
                          Icon(item.icon,
                            color: selected ? const Color(0xFF7C3AED) : Colors.white.withOpacity(0.5),
                            size: 21,
                          ),
                          const SizedBox(width: 14),
                          Text(item.label, style: GoogleFonts.poppins(
                            color: selected ? Colors.white : Colors.white.withOpacity(0.55),
                            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                            fontSize: 15,
                          )),
                          const Spacer(),
                          if (selected)
                            Container(
                              width: 6, height: 6,
                              decoration: const BoxDecoration(
                                color: Color(0xFF7C3AED),
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            })).toList(),

            Divider(color: Colors.white.withOpacity(0.07), height: 24),

            // About Us
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: ListTile(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                leading: Icon(Icons.info_outline_rounded, color: Colors.white.withOpacity(0.45), size: 21),
                title: Text('About Us', style: GoogleFonts.poppins(
                  color: Colors.white.withOpacity(0.55), fontSize: 15,
                )),
                onTap: () {
                  Get.back();
                  Get.to(() => const AboutUsView());
                },
              ),
            ),

            const Spacer(),

            Divider(color: Colors.white.withOpacity(0.07), height: 1),

            // Logout
            Padding(
              padding: const EdgeInsets.all(12),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    Get.back();
                    Get.defaultDialog(
                      title: 'Logout',
                      middleText: 'Are you sure you want to logout?',
                      textConfirm: 'Yes',
                      textCancel: 'No',
                      confirmTextColor: Colors.white,
                      onConfirm: () => authController.logout(),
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
                      children: [
                        const Icon(Icons.logout_rounded, color: Colors.redAccent, size: 20),
                        const SizedBox(width: 12),
                        Text('Logout', style: GoogleFonts.poppins(
                          color: Colors.redAccent,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        )),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
          ],
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  final int tab;
  const _NavItem({required this.icon, required this.label, required this.tab});
}
