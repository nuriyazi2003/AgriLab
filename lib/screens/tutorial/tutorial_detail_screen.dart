// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/hardware_data.dart';
import '../../data/hardware_setup_data.dart';
import '../../data/practical_lesson_data.dart';
import '../../data/software_setup_data.dart';
import '../../data/tutorial_data.dart';
import '../../models/tutorial_item.dart';

class TutorialDetailScreen extends StatelessWidget {
  final TutorialItem item;
  final int itemIndex;

  const TutorialDetailScreen({
    super.key,
    required this.item,
    required this.itemIndex,
  });

  Future<void> openVideo(String url) async {
    final uri = Uri.parse(url);

    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception('Could not open video link');
    }
  }

  IconData getIcon() {
    switch (item.type) {
      case 'hardware_required':
      case 'hardware_setup':
      case 'hardware':
        return Icons.memory;

      case 'software_setup':
      case 'software':
        return Icons.computer;

      case 'practical_lesson':
        return Icons.build_circle_outlined;

      case 'safety':
        return Icons.warning_amber_rounded;

      default:
        return Icons.lightbulb;
    }
  }

  bool get hasNextItem {
    return itemIndex + 1 < tutorialItems.length;
  }

  TutorialItem? get nextItem {
    if (!hasNextItem) return null;
    return tutorialItems[itemIndex + 1];
  }

  bool get showVideoPlaceholder {
    return item.type == 'hardware_setup' ||
        item.type == 'software_setup' ||
        item.type == 'practical_lesson';
  }

  void continueToNext(BuildContext context) {
    final next = nextItem;

    if (next == null) {
      Navigator.pop(context);
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => TutorialDetailScreen(
          item: next,
          itemIndex: itemIndex + 1,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final next = nextItem;

    return Scaffold(
      backgroundColor: const Color(0xFFE8FFF1),
      appBar: AppBar(
        title: Text(item.title),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (item.type == 'hardware_required')
              hardwareGridCard()
            else if (item.type == 'hardware_setup')
              hardwareSetupProcessList()
            else if (item.type == 'software_setup')
              softwareSetupProcessList()
            else if (item.type == 'practical_lesson')
              practicalLessonProcessList()
            else
              imageCard(),

            const SizedBox(height: 16),

            sectionCard(
              title: item.title,
              icon: getIcon(),
              child: Text(
                item.explanation,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.5,
                  color: Colors.black87,
                ),
              ),
            ),

            if (item.type != 'hardware_setup' &&
                item.type != 'software_setup' &&
                item.type != 'practical_lesson') ...[
              const SizedBox(height: 16),
              sectionCard(
                title: item.type == 'hardware_required'
                    ? 'Checklist'
                    : 'Steps',
                icon: Icons.checklist,
                child: Column(
                  children: item.steps.asMap().entries.map((entry) {
                    final index = entry.key;
                    final step = entry.value;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 13,
                            backgroundColor: Colors.green,
                            child: Text(
                              '${index + 1}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              step,
                              style: const TextStyle(
                                fontSize: 15,
                                height: 1.4,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],

            if (item.codeExample != null) ...[
              const SizedBox(height: 16),
              codeCard(item.codeExample!),
            ],

            if (showVideoPlaceholder) ...[
              const SizedBox(height: 16),
              videoPlaceholder(),
            ],

            const SizedBox(height: 18),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => continueToNext(context),
                child: Text(
                  next == null ? 'Finish' : 'Continue to ${next.title}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget imageCard() {
    return Container(
      width: double.infinity,
      height: 190,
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
      clipBehavior: Clip.antiAlias,
      child: item.imagePath == null
          ? placeholderImage()
          : Image.asset(
              item.imagePath!,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return placeholderImage();
              },
            ),
    );
  }

  Widget hardwareGridCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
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
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: hardwareItems.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.78,
        ),
        itemBuilder: (context, index) {
          final hardware = hardwareItems[index];

          return Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFE8FFF1),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: Colors.green.withOpacity(0.25),
              ),
            ),
            child: Column(
              children: [
                Expanded(
                  child: Image.asset(
                    hardware.imagePath,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.image,
                        color: Colors.green,
                        size: 42,
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  hardware.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  hardware.description,
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11.5,
                    height: 1.25,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget hardwareSetupProcessList() {
    return Column(
      children: hardwareSetupSteps.asMap().entries.map((entry) {
        final index = entry.key;
        final step = entry.value;

        return processCard(
          number: index + 1,
          title: step.title,
          explanation: step.explanation,
          imagePath: step.imagePath,
          placeholderIcon: Icons.image,
        );
      }).toList(),
    );
  }

  Widget softwareSetupProcessList() {
    return Column(
      children: softwareSetupSteps.asMap().entries.map((entry) {
        final index = entry.key;
        final step = entry.value;

        return processCard(
          number: index + 1,
          title: step.title,
          explanation: step.explanation,
          imagePath: step.imagePath,
          placeholderIcon: Icons.computer,
        );
      }).toList(),
    );
  }

  Widget practicalLessonProcessList() {
    final key = item.practicalKey;
    final steps = practicalLessonSteps[key] ?? [];

    return Column(
      children: steps.asMap().entries.map((entry) {
        final index = entry.key;
        final step = entry.value;

        return processCard(
          number: index + 1,
          title: step.title,
          explanation: step.explanation,
          imagePath: step.imagePath,
          placeholderIcon: Icons.build_circle_outlined,
        );
      }).toList(),
    );
  }

  Widget processCard({
    required int number,
    required String title,
    required String explanation,
    required String? imagePath,
    required IconData placeholderIcon,
  }) {
    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: Colors.green,
                child: Text(
                  '$number',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Container(
            width: double.infinity,
            height: 180,
            decoration: BoxDecoration(
              color: const Color(0xFFE8FFF1),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: Colors.green.withOpacity(0.25),
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: imagePath == null
                ? Center(
                    child: Icon(
                      placeholderIcon,
                      color: Colors.green,
                      size: 58,
                    ),
                  )
                : Image.asset(
                    imagePath,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Icon(
                          placeholderIcon,
                          color: Colors.green,
                          size: 58,
                        ),
                      );
                    },
                  ),
          ),

          const SizedBox(height: 14),

          Text(
            explanation,
            style: const TextStyle(
              fontSize: 15,
              height: 1.5,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget videoPlaceholder() {
    final hasVideo = item.videoUrl != null && item.videoUrl!.isNotEmpty;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.play_circle_fill,
                color: Colors.green,
              ),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Video Guide',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Container(
            width: double.infinity,
            height: 170,
            decoration: BoxDecoration(
              color: const Color(0xFFE8FFF1),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: Colors.green.withOpacity(0.25),
              ),
            ),
            child: const Center(
              child: Icon(
                Icons.ondemand_video,
                color: Colors.green,
                size: 58,
              ),
            ),
          ),

          const SizedBox(height: 14),

          Text(
            hasVideo
                ? 'Watch the video guide for this section.'
                : 'Video placeholder. Add the video link later.',
            style: const TextStyle(
              fontSize: 15,
              height: 1.5,
              color: Colors.black87,
            ),
          ),

          if (hasVideo) ...[
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                ),
                onPressed: () => openVideo(item.videoUrl!),
                icon: const Icon(Icons.play_circle_fill),
                label: const Text(
                  'Watch Video',
                  style: TextStyle(fontSize: 15),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget placeholderImage() {
    return const Center(
      child: Icon(
        Icons.image,
        color: Colors.green,
        size: 60,
      ),
    );
  }

  Widget sectionCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.green),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  Widget codeCard(String code) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Text(
        code,
        style: const TextStyle(
          fontSize: 14.5,
          height: 1.5,
          color: Colors.white,
          fontFamily: 'monospace',
        ),
      ),
    );
  }
}