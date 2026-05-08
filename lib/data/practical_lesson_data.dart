import '../models/practical_lesson_step.dart';

const Map<String, List<PracticalLessonStep>> practicalLessonSteps = {
  'hello': [
    PracticalLessonStep(
      title: 'Show Message',
      explanation:
          'Add a show string block inside on start. This will display a message when the micro:bit starts.',
      imagePath: null,
    ),
    PracticalLessonStep(
      title: 'Show Icons',
      explanation:
          'Add show icon blocks inside forever. The icons will repeat continuously while the micro:bit is powered on.',
      imagePath: null,
    ),
    PracticalLessonStep(
      title: 'Download Code',
      explanation:
          'Connect the micro:bit or REKA:BIT to the computer and download the program.',
      imagePath: null,
    ),
    PracticalLessonStep(
      title: 'Observe Output',
      explanation:
          'The micro:bit displays the message first, then repeats the heart animation.',
      imagePath: null,
    ),
  ],

  'soil_reading': [
    PracticalLessonStep(
      title: 'Connect Sensor',
      explanation:
          'Connect the Maker Soil Moisture Sensor to port P2:P12 on REKA:BIT.',
      imagePath: null,
    ),
    PracticalLessonStep(
      title: 'Read Value',
      explanation:
          'Use MakeCode blocks to read the soil moisture value from the sensor.',
      imagePath: null,
    ),
    PracticalLessonStep(
      title: 'Show Reading',
      explanation:
          'Press Button A to display the soil moisture reading on the micro:bit.',
      imagePath: null,
    ),
    PracticalLessonStep(
      title: 'Test Sensor',
      explanation:
          'Compare the reading when the sensor is dry and when it touches water or moist soil.',
      imagePath: null,
    ),
  ],

  'soil_status': [
    PracticalLessonStep(
      title: 'Create Variable',
      explanation:
          'Create a variable to store the soil moisture reading from the sensor.',
      imagePath: null,
    ),
    PracticalLessonStep(
      title: 'Set Threshold',
      explanation:
          'Choose a threshold value to decide when the soil is dry or moist.',
      imagePath: null,
    ),
    PracticalLessonStep(
      title: 'Use IF ELSE',
      explanation:
          'Use an IF ELSE condition to compare the soil moisture value with the threshold.',
      imagePath: null,
    ),
    PracticalLessonStep(
      title: 'Show Status',
      explanation:
          'Show a sad face and red LED when soil is dry. Show a smiley face and green LED when soil is moist.',
      imagePath: null,
    ),
  ],

  'auto_water': [
    PracticalLessonStep(
      title: 'Add Pump',
      explanation:
          'Add REKA:BIT motor blocks to control the water pump connected to MOTOR 2.',
      imagePath: null,
    ),
    PracticalLessonStep(
      title: 'Check Soil',
      explanation:
          'Use the soil moisture value to check whether the soil is dry.',
      imagePath: null,
    ),
    PracticalLessonStep(
      title: 'Pump ON',
      explanation:
          'If the soil is dry, turn on the water pump to water the plant.',
      imagePath: null,
    ),
    PracticalLessonStep(
      title: 'Pump OFF',
      explanation:
          'After watering for a few seconds, turn off the pump to avoid overwatering.',
      imagePath: null,
    ),
  ],

  'servo_pipe': [
    PracticalLessonStep(
      title: 'Connect Servo',
      explanation:
          'Connect the servo motor to servo port S1 on REKA:BIT.',
      imagePath: null,
    ),
    PracticalLessonStep(
      title: 'Attach Pipe',
      explanation:
          'Attach the water pipe to the servo horn so the pipe can move left and right.',
      imagePath: null,
    ),
    PracticalLessonStep(
      title: 'Move Servo',
      explanation:
          'Program the servo to rotate between 30 and 150 degrees while watering.',
      imagePath: null,
    ),
    PracticalLessonStep(
      title: 'Water Wider',
      explanation:
          'The moving pipe helps water cover a wider area of soil.',
      imagePath: null,
    ),
  ],
};