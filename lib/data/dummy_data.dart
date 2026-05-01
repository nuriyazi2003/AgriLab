import '../models/module.dart';

const List<LearningModule> learningModules = [
  LearningModule(
    title: 'Sequencing',
    description: 'Learn how instructions follow the correct order.',
    content:
        'Sequencing means arranging instructions in the correct order. '
        'In programming, the computer follows the instructions from top to bottom.',
     example:
      'START\n'
      'PREPARE soil\n'
      'PLANT seeds\n'
      'WATER plants\n'
      'PROVIDE sunlight\n'
      'END',
    agricultureExample:
      'In agriculture, sequencing is important when growing plants.\n\n'
      'Example:\n'
      '1. Prepare the soil\n'
      '2. Plant the seeds\n'
      '3. Water the plants\n'
      '4. Provide sunlight\n\n'
      'If the steps are not done in the correct order, the plant may not grow properly.',
  ),

  LearningModule(
    title: 'Input & Output',
    description: 'Understand how devices receive and show information.',
    content:
        'Input is information received by a system. '
        'Output is the result produced by the system after processing the input.\n\n'
        'In programming, input and output help a device interact with the real world.',
    example:
      'INPUT soil moisture value\n'
      'PROCESS moisture value\n'
      'IF soil is dry\n'
      '  OUTPUT red LED\n'
      '  OUTPUT pump ON\n'
      'ELSE\n'
      '  OUTPUT green LED\n'
      '  OUTPUT pump OFF\n'
      'END',
    agricultureExample:
      'In agriculture, a soil moisture sensor can be used as an input device.\n\n'
      'Example:\n'
      '• The sensor reads soil moisture\n'
      '• The micro:bit receives the value\n'
      '• If the soil is dry, the system turns on an LED or water pump\n\n'
      'This helps farmers or students understand when plants need water.',
  ),

  LearningModule(
  title: 'Variables',
  description: 'Learn how data is stored and used in programming.',

  content:
      'A variable is used to store data that can change during a program. '
      'Variables help the system remember values such as sensor readings or status.\n\n'

      'There are different types of variables:\n'
      '• Integer: stores numbers (e.g., 40)\n'
      '• String: stores text (e.g., "dry")\n\n'

      'Variables can also change their value:\n'
      'count = 1\n'
      'count = count + 1  (increment)\n'
      'count = count - 1  (decrement)\n\n'

      'Rules for naming variables:\n'
      '• Cannot contain spaces\n'
      '• Cannot start with a number\n'
      '• Cannot use reserved words like if, else, for, function\n',

  example:
      'moisture = 40\n\n'
      'IF moisture < 50\n'
      '  status = "dry"\n'
      'ELSE\n'
      '  status = "wet"\n'
      'END\n\n'
      'count = 1\n'
      'count = count + 1',
    
  agricultureExample:
      'In agriculture, a system can store soil moisture using a variable.\n\n'
      'For example, a sensor reads the soil moisture value and stores it in a variable called "moisture". '
      'If the value is low, the system knows the soil is dry and needs watering.',

),

  LearningModule(
  title: 'Conditionals',
  description: 'Learn how programs make decisions using conditions.',

  content:
      'Conditionals allow a program to make decisions based on a condition.\n\n'
      'The most common structure is the IF statement.\n\n'
      'If the condition is true, a certain action will happen.\n'
      'If the condition is false, a different action may happen.\n\n'
      'Key points:\n'
      '• Used to make decisions\n'
      '• Based on true or false conditions\n'
      '• Helps control program flow\n'
      '• Often uses IF and ELSE',

  agricultureExample:
      'In agriculture, conditionals can be used to decide when to water plants.\n\n'
      'Example:\n'
      '• If the soil is dry, water the plants\n'
      '• If the soil is wet, do not water the plants\n\n'
      'This helps prevent overwatering and ensures plants grow properly.',

  example:
      'moisture = 40\n\n'
      'IF moisture < 50\n'
      '  TURN ON pump\n'
      'ELSE\n'
      '  TURN OFF pump\n'
      'END',
),

  LearningModule(
  title: 'Loops',
  description: 'Learn how programs repeat actions automatically.',

  content:
      'Loops are used to repeat a set of instructions multiple times.\n\n'
      'Instead of writing the same code again and again, a loop will run it repeatedly.\n\n'
      'Loops are useful when a task needs to be done continuously or at regular intervals.\n\n'
      'Key points:\n'
      '• Repeats instructions\n'
      '• Saves time and code\n'
      '• Can run forever or until a condition is met\n'
      '• Common loop: WHILE loop',

  agricultureExample:
      'In agriculture, loops can be used to continuously monitor conditions.\n\n'
      'Example:\n'
      '• The system checks soil moisture every few seconds\n'
      '• If the soil is dry, it activates watering\n'
      '• This process repeats automatically\n\n'
      'This ensures plants are always monitored without manual checking.',

  example:
      'WHILE true\n'
      '  READ soil moisture\n'
      '  IF moisture < 50\n'
      '    TURN ON pump\n'
      '  ELSE\n'
      '    TURN OFF pump\n'
      '  WAIT 5 seconds\n'
      'END',
),
];