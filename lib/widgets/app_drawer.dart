// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../screens/tutorial/tutorial_screen.dart';

import '../screens/auth/login_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/learning/learning_module_screen.dart';
import '../screens/quiz/quiz_module_selection_screen.dart';
import '../screens/progress/progress_screen.dart';
import '../screens/activity/soil_moisture_simulation_screen.dart';

class AppDrawer extends StatelessWidget {
  final String selectedPage;

  const AppDrawer({super.key, required this.selectedPage});

  Future<void> logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();

    // Keeps user progress, only logs user out
    await prefs.remove('username');

    if (!context.mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  void goTo(BuildContext context, Widget screen) {
    Navigator.pop(context);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 320,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 28, 20, 24),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF08A045),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.green.withOpacity(0.25),
                          blurRadius: 14,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.eco, color: Colors.white),
                  ),
                  const SizedBox(width: 14),
                  const Text(
                    "AgriLab",
                    style: TextStyle(
                      color: Color(0xFF1F2937),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.chevron_left),
                  ),
                ],
              ),
            ),

            drawerItem(
              context,
              icon: Icons.home_outlined,
              title: "Dashboard",
              selected: selectedPage == "Dashboard",
              onTap: () => goTo(context, const HomeScreen()),
            ),

            drawerItem(
              context,
              icon: Icons.menu_book_outlined,
              title: "Learning",
              selected: selectedPage == "Learning",
              onTap: () => goTo(context, const LearningModuleScreen()),
            ),

            drawerItem(
              context,
              icon: Icons.play_circle_outline,
              title: "Simulation",
              selected: selectedPage == "Simulation",
              onTap: () => goTo(context, const SoilMoistureSimulationScreen()),
            ),

            drawerItem(
              context,
              icon: Icons.psychology_outlined,
              title: "Quiz",
              selected: selectedPage == "Quiz",
              onTap: () => goTo(context, const QuizModuleSelectionScreen()),
            ),

            drawerItem(
              context,
              icon: Icons.workspace_premium_outlined,
              title: "Progress",
              selected: selectedPage == "Progress",
              onTap: () => goTo(context, const ProgressScreen()),
            ),

            drawerItem(
              context,
              icon: Icons.monitor_heart_outlined,
              title: "Tutorial",
              selected: selectedPage == "Tutorial",
              onTap: () => goTo(context, const TutorialScreen()),
            ),

            const Spacer(),

            const Divider(),

            Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: drawerItem(
                context,
                icon: Icons.logout,
                title: "Sign Out",
                selected: false,
                onTap: () => logout(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget drawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF08A045) : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: Colors.green.withOpacity(0.25),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : [],
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: selected ? Colors.white : const Color(0xFF64748B),
              ),
              const SizedBox(width: 18),
              Text(
                title,
                style: TextStyle(
                  color: selected ? Colors.white : const Color(0xFF64748B),
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
