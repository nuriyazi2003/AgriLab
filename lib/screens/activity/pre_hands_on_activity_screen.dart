import 'package:flutter/material.dart';
import 'soil_moisture_simulation_screen.dart'; // IMPORT THIS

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
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              "Soil Moisture System",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 16),

            // Description
            Text(
              "In this activity, you will simulate how a smart irrigation system works.\n\n"
              "A soil moisture sensor checks if the soil is dry or wet.\n"
              "If the soil is dry, the pump turns ON.\n"
              "If the soil is wet, the pump turns OFF.",
            ),

            SizedBox(height: 20),

            // Logic Preview
            Text(
              "Logic:\nIF moisture < 50 → Pump ON\nIF moisture ≥ 50 → Pump OFF",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 30),

            // BUTTON 
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          SoilMoistureSimulationScreen(),
                    ),
                  );
                },
                child: Text("Start Simulation"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}