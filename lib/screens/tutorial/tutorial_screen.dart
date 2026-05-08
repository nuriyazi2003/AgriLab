// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../../data/tutorial_data.dart';
import '../../models/tutorial_item.dart';
import '../../widgets/app_drawer.dart';
import 'tutorial_detail_screen.dart';

class TutorialScreen extends StatelessWidget {
  const TutorialScreen({super.key});

  IconData getIcon(String type) {
    switch (type) {
      case 'hardware_required':
      case 'hardware_setup':
      case 'hardware':
        return Icons.memory;
      case 'software_setup':
      case 'software':
        return Icons.computer;
      case 'practical_lesson':
        return Icons.build_circle_outlined;
      case 'lesson':
        return Icons.school;
      case 'video':
        return Icons.play_circle_fill;
      case 'safety':
        return Icons.warning_amber_rounded;
      default:
        return Icons.lightbulb;
    }
  }
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8FFF1),
      appBar: AppBar(
        title: const Text('Tutorial'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      drawer: const AppDrawer(selectedPage: "Tutorial"),
      body: ListView.builder(
        padding: const EdgeInsets.all(18),
        itemCount: tutorialItems.length,
        itemBuilder: (context, index) {
          final item = tutorialItems[index];

          return tutorialButtonCard(
            context: context,
            item: item,
            number: index + 1,
            index: index,
          );
        },
      ),
    );
  }

  Widget tutorialButtonCard({
    required BuildContext context,
    required TutorialItem item,
    required int number,
    required int index,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => TutorialDetailScreen(
              item: item,
              itemIndex: index,
            ),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.10),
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
                getIcon(item.type),
                color: Colors.green,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item.shortDescription,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.35,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            const Icon(
              Icons.arrow_forward_ios,
              size: 18,
              color: Colors.green,
            ),
          ],
        ),
      ),
    );
  }
}