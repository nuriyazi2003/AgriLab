// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../../models/module.dart';
import '../activity/pre_hands_on_activity_screen.dart';

class ModuleDetailScreen extends StatelessWidget {
  final LearningModule module;

  const ModuleDetailScreen({
    super.key,
    required this.module,
  });

  @override
  Widget build(BuildContext context) {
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

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PreHandsOnActivityScreen(moduleTitle: module.title),
                    ),
                  );
                },
                child: const Text(
                  'Continue to Activity',
                  style: TextStyle(fontSize: 16),
                ),
              ),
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