class TutorialItem {
  final String title;
  final String shortDescription;
  final String explanation;
  final List<String> steps;
  final String type;
  final String? codeExample;
  final String? videoUrl;
  final String? imagePath;
  final String? practicalKey;

  const TutorialItem({
    required this.title,
    required this.shortDescription,
    required this.explanation,
    required this.steps,
    required this.type,
    this.codeExample,
    this.videoUrl,
    this.imagePath,
    this.practicalKey,
  });
}