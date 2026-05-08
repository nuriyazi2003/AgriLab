class HardwareSetupStep {
  final String title;
  final String explanation;
  final String? imagePath;

  const HardwareSetupStep({
    required this.title,
    required this.explanation,
    this.imagePath,
  });
}