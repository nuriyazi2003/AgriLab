// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../widgets/app_drawer.dart';
import '../auth/login_screen.dart';
import '../../data/dummy_data.dart';
import '../learning/module_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String username = "Student";

  final List<Map<String, dynamic>> modules = [
    {
      "title": "Sequencing",
      "subtitle": "Plant seeds in the right order",
      "icon": Icons.format_list_numbered,
    },
    {
      "title": "Input & Output",
      "subtitle": "Monitor soil sensors and water plants",
      "icon": Icons.swap_horiz,
    },
    {
      "title": "Conditionals",
      "subtitle": "Water plants based on conditions",
      "icon": Icons.account_tree_outlined,
    },
    {
      "title": "Loops",
      "subtitle": "Automate daily farm tasks",
      "icon": Icons.repeat,
    },
  ];

  Map<String, bool> doneModules = {};

  @override
  void initState() {
    super.initState();
    loadUserAndProgress();
  }

  Future<void> loadUserAndProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final savedUsername = prefs.getString('username') ?? "Student";

    final Map<String, bool> loadedDoneModules = {};

    for (final module in modules) {
      final String title = module["title"] as String;

      loadedDoneModules[title] =
          prefs.getBool("${savedUsername}_${title}_done") ?? false;
    }

    if (!mounted) return;

    setState(() {
      username = savedUsername;
      doneModules = loadedDoneModules;
    });
  }

  bool isUnlocked(int index) {
    if (index == 0) return true;

    final String previousTitle = modules[index - 1]["title"] as String;
    return doneModules[previousTitle] == true;
  }

  String getProgressText(String title) {
    return doneModules[title] == true ? "100% complete" : "0% complete";
  }

  double getProgressValue(String title) {
    return doneModules[title] == true ? 1.0 : 0.0;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove('username');

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  void openModule(String title) {
    final module = learningModules.firstWhere(
      (m) => m.title == title,
      orElse: () => learningModules[0],
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ModuleDetailScreen(module: module),
      ),
    ).then((_) => loadUserAndProgress());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(selectedPage: "Dashboard"),
      backgroundColor: const Color(0xFFEAF8F0),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: const Color(0xFF08A045),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.eco, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "AgriLab",
                  style: TextStyle(
                    color: Color(0xFF007A33),
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                Text(
                  "Learn to Code",
                  style: TextStyle(color: Color(0xFF08A045), fontSize: 10),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              // connect to progress screen later
            },
            icon: const Icon(Icons.bar_chart, color: Color(0xFF08A045)),
          ),
          IconButton(
            onPressed: logout,
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: Color(0xFFD9FBE7),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.logout,
                color: Color(0xFF007A33),
                size: 20,
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF06C755), Color(0xFF009E4D)],
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.green.withOpacity(0.25),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "☀️ Good morning!",
                  style: TextStyle(color: Colors.white),
                ),
                const SizedBox(height: 14),
                Text(
                  "Welcome, $username",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  "Master programming through agriculture",
                  style: TextStyle(color: Colors.white),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    statBox("0", "Day Streak"),
                    const SizedBox(width: 10),
                    statBox("0", "Plants\nGrown"),
                    const SizedBox(width: 10),
                    statBox("${overallProgress()}%", "Complete"),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              smallCard(
                Icons.water_drop_outlined,
                "Water Saved",
                "0L",
                Colors.blue,
              ),
              const SizedBox(width: 10),
              smallCard(
                Icons.emoji_events_outlined,
                "Badges",
                "${completedModules()}",
                Colors.orange,
              ),
              const SizedBox(width: 10),
              smallCard(
                Icons.eco_outlined,
                "XP Points",
                "${completedModules() * 20}",
                Colors.green,
              ),
            ],
          ),

          const SizedBox(height: 24),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Learning Path",
                style: TextStyle(
                  color: Color(0xFF007A33),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFD9FBE7),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "${modules.length} Modules",
                  style: const TextStyle(
                    color: Color(0xFF007A33),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          ...modules.asMap().entries.map((entry) {
            final int index = entry.key;
            final Map<String, dynamic> module = entry.value;

            final String title = module["title"] as String;
            final String subtitle = module["subtitle"] as String;
            final IconData icon = module["icon"] as IconData;

            final bool locked = !isUnlocked(index);

            return moduleCard(
              context,
              title: title,
              subtitle: subtitle,
              icon: icon,
              locked: locked,
              progressText: getProgressText(title),
              progressValue: getProgressValue(title),
            );
          }),

          const SizedBox(height: 16),

          SizedBox(
            height: 54,
            child: ElevatedButton.icon(
              onPressed: () {
                openModule("Sequencing");
              },
              icon: const Icon(Icons.eco),
              label: const Text(
                "Start Learning Journey",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF08A045),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  int completedModules() {
    return doneModules.values.where((done) => done == true).length;
  }

  int overallProgress() {
    if (modules.isEmpty) return 0;
    return ((completedModules() / modules.length) * 100).round();
  }

  Widget statBox(String number, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.22),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(
              number,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  Widget smallCard(IconData icon, String title, String value, Color iconColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: iconColor),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11),
            ),
            const SizedBox(height: 14),
            Text(
              value,
              style: const TextStyle(
                color: Color(0xFF007A33),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget moduleCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required bool locked,
    required String progressText,
    required double progressValue,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: locked
          ? () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Complete the previous module first"),
                ),
              );
            }
          : () {
              openModule(title);
            },
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: locked ? Colors.white.withOpacity(0.75) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: const Color(0xFFD9FBE7),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: const Color(0xFF08A045)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Opacity(
                opacity: locked ? 0.55 : 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            color: Color(0xFF007A33),
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const Spacer(),
                        locked
                            ? Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey.shade300,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Text(
                                  "Locked",
                                  style: TextStyle(fontSize: 11),
                                ),
                              )
                            : Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF08A045),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  doneModules[title] == true ? "Done" : "Start",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Color(0xFF08A045),
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          progressText,
                          style: const TextStyle(fontSize: 11),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    LinearProgressIndicator(
                      value: progressValue,
                      backgroundColor: const Color(0xFFD9FBE7),
                      color: const Color(0xFF08A045),
                      minHeight: 6,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right, color: Color(0xFF08A045)),
          ],
        ),
      ),
    );
  }
}