// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'package:flutter/material.dart';
import '../../widgets/app_drawer.dart';

class SoilMoistureSimulationScreen extends StatefulWidget {
  const SoilMoistureSimulationScreen({super.key});

  @override
  State<SoilMoistureSimulationScreen> createState() =>
      _SoilMoistureSimulationScreenState();
}

class _SoilMoistureSimulationScreenState
    extends State<SoilMoistureSimulationScreen> {
  double moisture = 30;
  double threshold = 50;

  bool hasRun = false;
  bool autoMode = false;
  Timer? autoTimer;

  Color ledColor = Colors.grey;
  String soilStatus = "Waiting...";
  String pumpStatus = "Pump status: -";
  String explanation = "Adjust the moisture value, then press Run Simulation.";

  bool get isDry => moisture < threshold;

  void runSimulation() {
    setState(() {
      hasRun = true;

      if (isDry) {
        ledColor = Colors.red;
        soilStatus = "Soil is DRY";
        pumpStatus = "Pump ON";
        explanation =
            "The moisture value (${moisture.toInt()}) is below the threshold (${threshold.toInt()}). "
            "The system detects dry soil, turns the LED red, and switches the pump ON.";
      } else {
        ledColor = Colors.green;
        soilStatus = "Soil is WET";
        pumpStatus = "Pump OFF";
        explanation =
            "The moisture value (${moisture.toInt()}) is equal to or above the threshold (${threshold.toInt()}). "
            "The system detects wet soil, turns the LED green, and keeps the pump OFF.";
      }
    });
  }

  void toggleAutoMode() {
    if (autoMode) {
      autoTimer?.cancel();
      setState(() {
        autoMode = false;
      });
      return;
    }

    setState(() {
      autoMode = true;
      hasRun = true;
    });

    autoTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        if (moisture < threshold) {
          moisture += 8;
        } else {
          moisture -= 4;
        }

        moisture = moisture.clamp(0, 100);

        if (moisture < threshold) {
          ledColor = Colors.red;
          soilStatus = "Soil is DRY";
          pumpStatus = "Pump ON";
          explanation =
              "Auto Mode is running. The system keeps checking the soil moisture. "
              "Since the soil is dry, the pump turns ON and moisture increases.";
        } else {
          ledColor = Colors.green;
          soilStatus = "Soil is WET";
          pumpStatus = "Pump OFF";
          explanation =
              "Auto Mode is running. The soil has enough moisture, so the pump turns OFF. "
              "Moisture slowly decreases over time.";
        }
      });
    });
  }

  void resetSimulation() {
    autoTimer?.cancel();

    setState(() {
      moisture = 30;
      threshold = 50;
      hasRun = false;
      autoMode = false;
      ledColor = Colors.grey;
      soilStatus = "Waiting...";
      pumpStatus = "Pump status: -";
      explanation = "Adjust the moisture value, then press Run Simulation.";
    });
  }

  @override
  void dispose() {
    autoTimer?.cancel();
    super.dispose();
  }

  Widget infoCard(String title, String body, {IconData? icon}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null) ...[
            Icon(icon, color: Colors.green, size: 26),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  body,
                  style: const TextStyle(
                    fontSize: 14.5,
                    height: 1.45,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget sliderCard({
    required String title,
    required double value,
    required ValueChanged<double> onChanged,
    required IconData icon,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.green),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Text(
                value.toInt().toString(),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ],
          ),
          Slider(
            value: value,
            min: 0,
            max: 100,
            divisions: 100,
            label: value.toInt().toString(),
            activeColor: Colors.green,
            onChanged: autoMode ? null : onChanged,
          ),
        ],
      ),
    );
  }

  Widget microbitVisual() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            "micro:bit LED Output",
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 12),
          Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(
                'assets/images/microbit.png',
                width: 280,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 280,
                    height: 180,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Center(
                      child: Text("micro:bit image not found"),
                    ),
                  );
                },
              ),
              Positioned(
                top: 42,
                child: SizedBox(
                  width: 86,
                  child: Wrap(
                    spacing: 5,
                    runSpacing: 5,
                    children: List.generate(25, (index) {
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: hasRun ? ledColor : Colors.grey,
                          shape: BoxShape.circle,
                          boxShadow: hasRun
                              ? [
                                  BoxShadow(
                                    color: ledColor.withOpacity(0.8),
                                    blurRadius: 8,
                                  ),
                                ]
                              : [],
                        ),
                      );
                    }),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget soilVisual() {
    final Color soilColor = hasRun
        ? isDry
            ? Colors.brown
            : Colors.green
        : Colors.grey;

    final String plantEmoji = hasRun
        ? isDry
            ? "🥀"
            : "🌱"
        : "🌿";

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: hasRun
            ? isDry
                ? Colors.orange.shade50
                : Colors.green.shade50
            : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: soilColor.withOpacity(0.4),
        ),
      ),
      child: Column(
        children: [
          Text(
            plantEmoji,
            style: const TextStyle(fontSize: 54),
          ),
          const SizedBox(height: 8),
          Text(
            soilStatus,
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: soilColor,
            ),
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: moisture / 100,
            minHeight: 12,
            backgroundColor: Colors.grey.shade300,
            color: soilColor,
            borderRadius: BorderRadius.circular(20),
          ),
          const SizedBox(height: 8),
          Text("Moisture Level: ${moisture.toInt()}%"),
        ],
      ),
    );
  }

  Widget outputCard() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: hasRun && isDry ? Colors.red.shade50 : Colors.green.shade50,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: hasRun && isDry ? Colors.red.shade200 : Colors.green.shade200,
        ),
      ),
      child: Column(
        children: [
          Icon(
            hasRun && isDry ? Icons.water_drop : Icons.check_circle,
            color: hasRun && isDry ? Colors.red : Colors.green,
            size: 36,
          ),
          const SizedBox(height: 8),
          Text(
            pumpStatus,
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: hasRun && isDry ? Colors.red : Colors.green,
            ),
          ),
        ],
      ),
    );
  }

  Widget codePreviewCard() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        "moisture = ${moisture.toInt()}\n"
        "threshold = ${threshold.toInt()}\n\n"
        "IF moisture < threshold\n"
        "  LED = RED\n"
        "  PUMP = ON\n"
        "ELSE\n"
        "  LED = GREEN\n"
        "  PUMP = OFF\n"
        "END",
        style: const TextStyle(
          color: Colors.white,
          fontFamily: 'monospace',
          fontSize: 14.5,
          height: 1.5,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(selectedPage: "Simulation"),
      backgroundColor: const Color(0xFFE8FFF1),
      appBar: AppBar(
        title: const Text("Soil Moisture Simulation"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            infoCard(
              "Purpose",
              "This simulation shows how a smart farming system uses moisture input, variables, conditionals, and output to control a pump.",
              icon: Icons.eco,
            ),

            sliderCard(
              title: "Soil Moisture",
              value: moisture,
              icon: Icons.water_drop,
              onChanged: (value) {
                setState(() {
                  moisture = value;
                  if (hasRun) runSimulation();
                });
              },
            ),

            sliderCard(
              title: "Dry Soil Threshold",
              value: threshold,
              icon: Icons.tune,
              onChanged: (value) {
                setState(() {
                  threshold = value;
                  if (hasRun) runSimulation();
                });
              },
            ),

            microbitVisual(),

            soilVisual(),

            outputCard(),

            codePreviewCard(),

            infoCard(
              "Logic Explanation",
              explanation,
              icon: Icons.lightbulb,
            ),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: runSimulation,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text("Run"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: toggleAutoMode,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: autoMode ? Colors.orange : Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text(autoMode ? "Stop Auto" : "Auto Mode"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: resetSimulation,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.green,
                  side: const BorderSide(color: Colors.green),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text("Reset"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}