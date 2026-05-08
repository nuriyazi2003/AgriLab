import '../models/hardware_item.dart';

const List<HardwareItem> hardwareItems = [
  HardwareItem(
    name: 'REKA:BIT with micro:bit',
    description: 'The main controller board used to run the program.',
    imagePath: 'assets/images/tutorial/rekabit.png',
  ),
  HardwareItem(
    name: 'Maker Soil Moisture Sensor',
    description: 'Detects whether the soil is dry, moist, or wet.',
    imagePath: 'assets/images/tutorial/sensor.png',
  ),
  HardwareItem(
    name: 'Water Pump with Pipe',
    description: 'Pumps water to the plant when the soil is dry.',
    imagePath: 'assets/images/tutorial/pump.png',
  ),
  HardwareItem(
    name: 'Servo Motor',
    description: 'Moves the water pipe to cover a wider area of soil.',
    imagePath: 'assets/images/tutorial/motor.png',
  ),
  HardwareItem(
    name: 'Grove Cable',
    description: 'Connects the soil moisture sensor to the REKA:BIT board.',
    imagePath: 'assets/images/tutorial/cable.png',
  ),
  HardwareItem(
    name: 'Servo Extension Cable',
    description: 'Extends the servo motor cable so it can reach the board.',
    imagePath: 'assets/images/tutorial/extension.png',
  ),
  HardwareItem(
    name: 'Popsicle Stick',
    description: 'Holds the servo motor and helps direct the water pipe.',
    imagePath: 'assets/images/tutorial/popsicle.png',
  ),
];