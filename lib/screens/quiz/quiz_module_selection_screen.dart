// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../../data/dummy_data.dart';
import 'quiz_screen.dart';
import '../../widgets/app_drawer.dart';

class QuizModuleSelectionScreen extends StatelessWidget {
  const QuizModuleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(selectedPage: "Quiz"),
      backgroundColor: const Color(0xFFE8FFF1),
      appBar: AppBar(
        title: const Text('Choose Quiz'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: learningModules.length,
        itemBuilder: (context, index) {
          final module = learningModules[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 14),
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
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                backgroundColor: const Color(0xFFE8FFF1),
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                module.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  '${module.quizQuestions.length} questions',
                  style: TextStyle(
                    color: Colors.grey.shade700,
                  ),
                ),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 18,
                color: Colors.green,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => QuizScreen(module: module),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}