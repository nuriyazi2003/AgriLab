import '../models/hardware_setup_step.dart';

const List<HardwareSetupStep> hardwareSetupSteps = [
  HardwareSetupStep(
    title: 'Step 1: Connect Soil Moisture Sensor',
    explanation:
        'Connect the Maker Soil Moisture Sensor to port P2:P12 on the REKA:BIT board. This sensor will read the moisture level of the soil.',
    imagePath: null,
  ),

  HardwareSetupStep(
    title: 'Step 2: Connect Water Pump',
    explanation:
        'Connect the water pump wires to MOTOR 2 on the REKA:BIT board. The pump will turn on when the soil is dry.',
    imagePath: null,
  ),

  HardwareSetupStep(
    title: 'Step 3: Attach Servo Motor to Popsicle Stick',
    explanation:
        'Use double-sided tape and cable ties to attach the servo motor to the popsicle stick. This helps hold the water pipe direction.',
    imagePath: null,
  ),

  HardwareSetupStep(
    title: 'Step 4: Connect Servo Motor',
    explanation:
        'Connect the servo extension cable to the servo motor, then connect it to servo port S1 on the REKA:BIT board.',
    imagePath: null,
  ),

  HardwareSetupStep(
    title: 'Step 5: Attach Water Pipe',
    explanation:
        'Attach one end of the water pipe to the water pump. Attach the other end to the servo motor horn so the pipe can move.',
    imagePath: null,
  ),

  HardwareSetupStep(
    title: 'Step 6: Insert Batteries',
    explanation:
        'Insert four AA batteries into the battery holder. The batteries provide power to the REKA:BIT board, pump, and servo motor.',
    imagePath: null,
  ),

  HardwareSetupStep(
    title: 'Step 7: Power On REKA:BIT',
    explanation:
        'Connect the battery holder to the power jack and turn on the REKA:BIT board. The hardware setup is now ready for coding.',
    imagePath: null,
  ),
];