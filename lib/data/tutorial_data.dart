import '../models/tutorial_item.dart';

const List<TutorialItem> tutorialItems = [
  TutorialItem(
    title: 'Introduction',
    type: 'intro',
    shortDescription: 'Learn what the auto plant watering system does.',
    explanation:
        'In this tutorial, you will learn how to build an automatic plant watering system using micro:bit, REKA:BIT, a soil moisture sensor, a water pump, and a servo motor. This project helps students understand how programming can solve agriculture problems.',
    imagePath: 'assets/images/tutorial/rekabit.png',
    steps: [
      'The soil moisture sensor reads the soil condition.',
      'The micro:bit processes the sensor value.',
      'If the soil is dry, the water pump turns on.',
      'The servo motor moves the pipe to water a wider area.',
      'Students learn programming concepts using a real agriculture example.',
    ],
  ),

  TutorialItem(
    title: 'Hardware Required',
    type: 'hardware_required',
    shortDescription: 'View the components needed for this project.',
    explanation:
        'These are the hardware components needed to build the auto plant watering system. Each component has an important role in detecting soil moisture, controlling water, or supporting the system.',
    steps: [
      'Prepare all hardware components before starting.',
      'Check that the sensor, pump, servo motor, and cables are available.',
      'Make sure the REKA:BIT and micro:bit are ready to use.',
      'Use the pictures to identify each component clearly.',
    ],
  ),

  TutorialItem(
    title: 'Hardware Setup',
    type: 'hardware_setup',
    shortDescription: 'Connect the sensor, pump, servo, and power.',
    explanation:
        'In this section, students learn how to connect the hardware components correctly before coding the micro:bit.',
    videoUrl: null,
    steps: [
      'Connect the Maker Soil Moisture Sensor to port P2:P12 on REKA:BIT.',
      'Connect the water pump wires to MOTOR 2.',
      'Attach the servo motor to the popsicle stick.',
      'Connect the servo extension cable to servo port S1.',
      'Attach the water pipe to the water pump.',
      'Insert batteries into the battery holder.',
      'Connect the battery holder to the power jack.',
      'Turn on the REKA:BIT board.',
    ],
  ),

  TutorialItem(
    title: 'Software Setup',
    type: 'software_setup',
    shortDescription: 'Prepare MakeCode and add the REKA:BIT extension.',
    explanation:
        'Students use Microsoft MakeCode to program the micro:bit. The REKA:BIT extension must be added so the board can control the soil moisture sensor, water pump, and servo motor.',
    videoUrl: null,
    steps: [
      'Open the MakeCode Editor in a browser.',
      'Click New Project.',
      'Give your project a suitable name.',
      'Click Create.',
      'Click the settings icon.',
      'Select Extensions.',
      'Search for rekabit.',
      'Add the REKA:BIT extension.',
      'Start coding using blocks.',
    ],
  ),

  TutorialItem(
    title: 'Lesson 1:Hello',
    type: 'practical_lesson',
    practicalKey: 'hello',
    shortDescription: 'Display a message and icon on micro:bit.',
    explanation:
        'This practical introduces basic micro:bit output. Students learn how on start runs first and forever repeats continuously.',
    imagePath: 'assets/images/tutorial/rekabit.png',
    steps: [
      'Add a show string block.',
      'Add show icon blocks.',
      'Download the code.',
      'Observe the micro:bit display.',
    ],
    codeExample:
        'ON START\n'
        '  SHOW STRING "Hello!"\n\n'
        'FOREVER\n'
        '  SHOW ICON heart\n'
        '  SHOW ICON small heart',
    videoUrl: null,
  ),

  TutorialItem(
    title: 'Lesson 2: Soil Reading',
    type: 'practical_lesson',
    practicalKey: 'soil_reading',
    shortDescription: 'Read moisture value from the soil sensor.',
    explanation:
        'This practical shows how the soil moisture sensor gives input to the micro:bit. The value can be displayed as output.',
    imagePath: 'assets/images/tutorial/sensor.png',
    steps: [
      'Connect the sensor to P2.',
      'Read the sensor value.',
      'Press Button A.',
      'Show the reading.',
    ],
    codeExample:
        'FOREVER\n'
        '  IF button A is pressed\n'
        '    READ soil moisture from P2\n'
        '    SHOW soil moisture value',
    videoUrl: null,
  ),

  TutorialItem(
    title: 'Lesson 3: Soil Status',
    type: 'practical_lesson',
    practicalKey: 'soil_status',
    shortDescription: 'Decide if soil is dry, moist, or wet.',
    explanation:
        'This practical uses variables and conditionals to decide the soil condition based on the sensor reading.',
    imagePath: 'assets/images/tutorial/sensor.png',
    steps: [
      'Create soil moisture variable.',
      'Store sensor reading.',
      'Set a threshold.',
      'Use IF ELSE to show status.',
    ],
    codeExample:
        'SET soilMoisture = READ analog P2\n\n'
        'IF soilMoisture > threshold\n'
        '  SHOW sad face\n'
        '  TURN RGB LED red\n'
        'ELSE\n'
        '  SHOW smiley face\n'
        '  TURN RGB LED green',
    videoUrl: null,
  ),

  TutorialItem(
    title: 'Lesson 4: Auto Water',
    type: 'practical_lesson',
    practicalKey: 'auto_water',
    shortDescription: 'Turn on pump when soil is dry.',
    explanation:
        'This practical controls the water pump automatically when the soil moisture value shows that the plant needs water.',
    imagePath: 'assets/images/tutorial/pump.png',
    steps: [
      'Check soil moisture.',
      'If dry, turn pump on.',
      'Wait while watering.',
      'Turn pump off.',
    ],
    codeExample:
        'FOREVER\n'
        '  SET soilMoisture = READ analog P2\n'
        '  IF soilMoisture > threshold\n'
        '    TURN pump ON\n'
        '    WAIT 5 seconds\n'
        '    TURN pump OFF',
    videoUrl: null,
  ),

  TutorialItem(
    title: 'Lesson 5: Servo Pipe',
    type: 'practical_lesson',
    practicalKey: 'servo_pipe',
    shortDescription: 'Move the pipe using servo motor.',
    explanation:
        'This practical uses a servo motor to move the water pipe so that water can cover a wider area of soil.',
    imagePath: 'assets/images/tutorial/motor.png',
    steps: [
      'Connect servo to S1.',
      'Attach pipe to servo horn.',
      'Rotate servo while watering.',
      'Stop when soil is moist.',
    ],
    codeExample:
        'IF soilMoisture > threshold\n'
        '  TURN pump ON\n'
        '  SERVO S1 TO 30 degrees\n'
        '  SERVO S1 TO 150 degrees\n'
        '  TURN pump OFF',
    videoUrl: null,
  ),


  TutorialItem(
    title: 'Safety Reminder',
    type: 'safety',
    shortDescription: 'Keep water away from electronics.',
    explanation:
        'This project uses water and electronic components. Students must be careful to avoid damaging the micro:bit, REKA:BIT, sensor, and cables.',
    imagePath: 'assets/images/tutorial/pump.png',
    steps: [
      'Keep water away from the REKA:BIT board.',
      'Keep water away from the micro:bit.',
      'Do not wet exposed electronic components.',
      'Make sure the water pipe points toward the soil.',
      'Turn off the power before changing hardware connections.',
      'Ask a teacher for help if you are unsure.',
    ],
  ),
];