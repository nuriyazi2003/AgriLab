class SoftwareSetupStep {
  final String title;
  final String explanation;
  final String? imagePath;

  const SoftwareSetupStep({
    required this.title,
    required this.explanation,
    this.imagePath,
  });
}