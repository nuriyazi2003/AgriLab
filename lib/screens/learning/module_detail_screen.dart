// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/dummy_data.dart';
import '../../models/module.dart';
import '../quiz/quiz_screen.dart';

class ModuleDetailScreen extends StatelessWidget {
  final LearningModule module;

  const ModuleDetailScreen({
    super.key,
    required this.module,
  });

  Future<void> markModuleDone() async {
    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString('username') ?? "Student";

    await prefs.setBool("${username}_${module.title}_done", true);
  }

  LearningModule? getNextModule() {
    final currentIndex = learningModules.indexWhere(
      (item) => item.title == module.title,
    );

    if (currentIndex == -1) return null;

    if (currentIndex + 1 >= learningModules.length) {
      return null;
    }

    return learningModules[currentIndex + 1];
  }

  Future<void> goToQuiz(BuildContext context) async {
    await markModuleDone();

    if (!context.mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => QuizScreen(module: module),
      ),
    );
  }

  Future<void> goToNextModule(BuildContext context) async {
    await markModuleDone();

    if (!context.mounted) return;

    final nextModule = getNextModule();

    if (nextModule == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('You have completed all modules!'),
        ),
      );

      Navigator.pop(context);
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ModuleDetailScreen(module: nextModule),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final nextModule = getNextModule();

    return Scaffold(
      backgroundColor: const Color(0xFFE8FFF1),
      appBar: AppBar(
        title: Text(module.title),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sectionCard(
              title: 'What is ${module.title}?',
              content: module.content,
              icon: Icons.lightbulb,
            ),

            const SizedBox(height: 16),

            sectionCard(
              title: 'Example',
              content: module.example,
              icon: Icons.code,
              isCode: true,
            ),

            const SizedBox(height: 16),

            sectionCard(
              title: 'Agriculture Example',
              content: module.agricultureExample,
              icon: Icons.eco,
            ),

            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () => goToQuiz(context),
                      child: const Text(
                        'Take Quiz',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: SizedBox(
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () => goToNextModule(context),
                      child: Text(
                        nextModule == null ? 'Finish' : 'Next Module',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget sectionCard({
    required String title,
    required String content,
    required IconData icon,
    bool isCode = false,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isCode ? Colors.black87 : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: isCode ? Colors.white : Colors.green),
              const SizedBox(width: 10),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isCode ? Colors.white : Colors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            content,
            style: TextStyle(
              fontSize: 15,
              height: 1.5,
              color: isCode ? Colors.white : Colors.black87,
              fontFamily: isCode ? 'monospace' : null,
            ),
          ),
        ],
      ),
    );
  }
}