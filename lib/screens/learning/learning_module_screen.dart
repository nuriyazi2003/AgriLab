import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/app_colors.dart';
import '../../data/dummy_data.dart';
import '../../models/module.dart';
import 'module_detail_screen.dart';
import '../../widgets/app_drawer.dart';

class LearningModuleScreen extends StatefulWidget {
  const LearningModuleScreen({super.key});

  @override
  State<LearningModuleScreen> createState() => _LearningModuleScreenState();
}

class _LearningModuleScreenState extends State<LearningModuleScreen> {
  Map<String, bool> doneModules = {};

  @override
  void initState() {
    super.initState();
    loadModuleProgress();
  }

  Future<void> loadModuleProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString('username') ?? "Student";

    final Map<String, bool> loadedDoneModules = {};

    for (final module in learningModules) {
      loadedDoneModules[module.title] =
          prefs.getBool("${username}_${module.title}_done") ?? false;
    }

    if (!mounted) return;

    setState(() {
      doneModules = loadedDoneModules;
    });
  }

  bool isUnlocked(int index) {
    if (index == 0) return true;

    final previousModule = learningModules[index - 1];
    return doneModules[previousModule.title] == true;
  }

  void openModule(BuildContext context, LearningModule module, bool unlocked) {
    if (!unlocked) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Complete the previous module first"),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ModuleDetailScreen(module: module),
      ),
    ).then((_) => loadModuleProgress());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(selectedPage: "Learning"),
      appBar: AppBar(
        title: const Text('Learning Modules'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Your Learning Path',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Complete each module to unlock the next one.',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textLight,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: learningModules.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final module = learningModules[index];
                  final unlocked = isUnlocked(index);
                  final done = doneModules[module.title] == true;

                  return _ModuleCard(
                    module: module,
                    unlocked: unlocked,
                    done: done,
                    onTap: () => openModule(context, module, unlocked),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  final LearningModule module;
  final bool unlocked;
  final bool done;
  final VoidCallback onTap;

  const _ModuleCard({
    required this.module,
    required this.unlocked,
    required this.done,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: unlocked ? 1 : 0.55,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColors.lightGreen,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  done
                      ? Icons.check_circle
                      : unlocked
                          ? Icons.menu_book_rounded
                          : Icons.lock_outline,
                  color: AppColors.primaryDark,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      module.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      module.description,
                      style: const TextStyle(
                        color: AppColors.textLight,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: 110,
                      child: ElevatedButton(
                        onPressed: onTap,
                        child: Text(
                          done
                              ? "Done"
                              : unlocked
                                  ? "Open"
                                  : "Locked",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}