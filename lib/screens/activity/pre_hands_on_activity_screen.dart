import 'package:flutter/material.dart';

class PreHandsOnActivityScreen extends StatelessWidget {
  final String moduleTitle;

  const PreHandsOnActivityScreen({
    super.key,
    required this.moduleTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pre Hands-On Activity")),
      body: const Center(
        child: Text("Pre Hands-On Activity Page"),
      ),
    );
  }
}