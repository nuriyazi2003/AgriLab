// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/dummy_data.dart';
import '../../widgets/app_drawer.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  bool loading = true;

  int completedModules = 0;
  int completedQuizzes = 0;
  int totalQuizScore = 0;
  int totalQuizQuestions = 0;

  Map<String, bool> moduleDoneMap = {};
  Map<String, bool> quizDoneMap = {};
  Map<String, int> quizScoreMap = {};
  Map<String, int> quizTotalMap = {};

  @override
  void initState() {
    super.initState();
    loadProgress();
  }

  Future<void> loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString('username') ?? 'Student';

    int modulesDone = 0;
    int quizzesDone = 0;
    int scoreSum = 0;
    int questionSum = 0;

    final Map<String, bool> tempModuleDoneMap = {};
    final Map<String, bool> tempQuizDoneMap = {};
    final Map<String, int> tempQuizScoreMap = {};
    final Map<String, int> tempQuizTotalMap = {};

    for (final module in learningModules) {
      final moduleDone =
          prefs.getBool('${username}_${module.title}_done') ?? false;

      final quizDone =
          prefs.getBool('${username}_${module.title}_quiz_done') ?? false;

      final quizScore =
          prefs.getInt('${username}_${module.title}_quiz_score') ?? 0;

      final quizTotal = prefs.getInt('${username}_${module.title}_quiz_total') ??
          module.quizQuestions.length;

      tempModuleDoneMap[module.title] = moduleDone;
      tempQuizDoneMap[module.title] = quizDone;
      tempQuizScoreMap[module.title] = quizScore;
      tempQuizTotalMap[module.title] = quizTotal;

      if (moduleDone) {
        modulesDone++;
      }

      if (quizDone) {
        quizzesDone++;
        scoreSum += quizScore;
        questionSum += quizTotal;
      }
    }

    setState(() {
      completedModules = modulesDone;
      completedQuizzes = quizzesDone;
      totalQuizScore = scoreSum;
      totalQuizQuestions = questionSum;

      moduleDoneMap = tempModuleDoneMap;
      quizDoneMap = tempQuizDoneMap;
      quizScoreMap = tempQuizScoreMap;
      quizTotalMap = tempQuizTotalMap;

      loading = false;
    });
  }

  double get moduleProgress {
    if (learningModules.isEmpty) return 0;
    return completedModules / learningModules.length;
  }

  double get quizProgress {
    if (learningModules.isEmpty) return 0;
    return completedQuizzes / learningModules.length;
  }

  double get averageQuizScore {
    if (totalQuizQuestions == 0) return 0;
    return totalQuizScore / totalQuizQuestions;
  }

  Future<void> resetProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString('username') ?? 'Student';

    for (final module in learningModules) {
      await prefs.remove('${username}_${module.title}_done');
      await prefs.remove('${username}_${module.title}_quiz_done');
      await prefs.remove('${username}_${module.title}_quiz_score');
      await prefs.remove('${username}_${module.title}_quiz_total');
    }

    await loadProgress();
  }

  Future<void> confirmReset() async {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        title: const Text('Reset Progress?'),
        content: const Text(
          'This will clear all completed modules and quiz scores.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              Navigator.pop(context);
              await resetProgress();
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(selectedPage: "Progress"),
      backgroundColor: const Color(0xFFE8FFF1),
      appBar: AppBar(
        title: const Text('Progress'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: confirmReset,
            icon: const Icon(Icons.refresh),
            tooltip: 'Reset Progress',
          ),
        ],
      ),
      body: loading
          ? const Center(
              child: CircularProgressIndicator(color: Colors.green),
            )
          : RefreshIndicator(
              onRefresh: loadProgress,
              color: Colors.green,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  summaryCard(),

                  const SizedBox(height: 16),

                  progressCard(
                    title: 'Learning Modules',
                    icon: Icons.menu_book,
                    progress: moduleProgress,
                    valueText:
                        '$completedModules/${learningModules.length} completed',
                  ),

                  const SizedBox(height: 12),

                  progressCard(
                    title: 'Quizzes',
                    icon: Icons.quiz,
                    progress: quizProgress,
                    valueText:
                        '$completedQuizzes/${learningModules.length} completed',
                  ),

                  const SizedBox(height: 12),

                  progressCard(
                    title: 'Quiz Score',
                    icon: Icons.stars,
                    progress: averageQuizScore,
                    valueText: totalQuizQuestions == 0
                        ? 'No quiz attempted yet'
                        : '$totalQuizScore/$totalQuizQuestions total score',
                  ),

                  const SizedBox(height: 22),

                  const Text(
                    'Module Details',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  ...learningModules.map((module) {
                    final moduleDone = moduleDoneMap[module.title] ?? false;
                    final quizDone = quizDoneMap[module.title] ?? false;
                    final quizScore = quizScoreMap[module.title] ?? 0;
                    final quizTotal =
                        quizTotalMap[module.title] ?? module.quizQuestions.length;

                    return moduleProgressTile(
                      title: module.title,
                      description: module.description,
                      moduleDone: moduleDone,
                      quizDone: quizDone,
                      quizScore: quizScore,
                      quizTotal: quizTotal,
                    );
                  }),
                ],
              ),
            ),
    );
  }

  Widget summaryCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.green,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.28),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 30,
            backgroundColor: Colors.white,
            child: Icon(
              Icons.emoji_events,
              color: Colors.green,
              size: 32,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Overall Progress',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${((moduleProgress + quizProgress) / 2 * 100).round()}% completed',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget progressCard({
    required String title,
    required IconData icon,
    required double progress,
    required String valueText,
  }) {
    final percentage = (progress * 100).round();

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: const Color(0xFFE8FFF1),
            child: Icon(
              icon,
              color: Colors.green,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 7),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 9,
                    backgroundColor: Colors.grey.shade200,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  valueText,
                  style: TextStyle(
                    fontSize: 13.5,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '$percentage%',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
        ],
      ),
    );
  }

  Widget moduleProgressTile({
    required String title,
    required String description,
    required bool moduleDone,
    required bool quizDone,
    required int quizScore,
    required int quizTotal,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: moduleDone ? Colors.green : Colors.grey.shade300,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 23,
            backgroundColor:
                moduleDone ? Colors.green : Colors.grey.shade200,
            child: Icon(
              moduleDone ? Icons.check : Icons.lock_open,
              color: moduleDone ? Colors.white : Colors.grey.shade700,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 13.5,
                    color: Colors.grey.shade700,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    statusChip(
                      text: moduleDone ? 'Module done' : 'Module not done',
                      color: moduleDone ? Colors.green : Colors.orange,
                    ),
                    const SizedBox(width: 8),
                    statusChip(
                      text: quizDone
                          ? 'Quiz $quizScore/$quizTotal'
                          : 'Quiz not done',
                      color: quizDone ? Colors.blue : Colors.grey,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget statusChip({
    required String text,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.13),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}