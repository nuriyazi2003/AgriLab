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
    quizQuestions: [
      QuizQuestion(
        question: 'What does sequencing mean?',
        options: [
          'Arranging instructions in the correct order',
          'Repeating instructions many times',
          'Storing data in a variable',
          'Making a decision using IF',
        ],
        answer: 0,
      ),
      QuizQuestion(
        question: 'How does a computer usually follow instructions?',
        options: [
          'From bottom to top',
          'Randomly',
          'From top to bottom',
          'Only when there is an error',
        ],
        answer: 2,
      ),
      QuizQuestion(
        question: 'Which step should usually happen first when growing plants?',
        options: [
          'Water the plants',
          'Prepare the soil',
          'Provide sunlight',
          'Check the height',
        ],
        answer: 1,
      ),
      QuizQuestion(
        question: 'Which one shows the correct sequence?',
        options: [
          'Plant seeds → Prepare soil → Water plants',
          'Prepare soil → Plant seeds → Water plants',
          'Water plants → Plant seeds → Prepare soil',
          'Provide sunlight → Prepare soil → Plant seeds',
        ],
        answer: 1,
      ),
      QuizQuestion(
        question: 'Why is sequencing important in programming?',
        options: [
          'It makes steps happen in the correct order',
          'It changes the app color only',
          'It removes all variables',
          'It stops the program from running',
        ],
        answer: 0,
      ),
    ],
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
    quizQuestions: [
      QuizQuestion(
        question: 'What is input?',
        options: [
          'Information received by a system',
          'The final result shown by a system',
          'A type of loop',
          'A programming error',
        ],
        answer: 0,
      ),
      QuizQuestion(
        question: 'What is output?',
        options: [
          'Information received by the system',
          'The result produced by the system',
          'The name of a variable',
          'A repeated instruction',
        ],
        answer: 1,
      ),
      QuizQuestion(
        question: 'In a soil moisture system, which one is an input?',
        options: [
          'Red LED',
          'Water pump',
          'Soil moisture value',
          'Message on screen',
        ],
        answer: 2,
      ),
      QuizQuestion(
        question: 'If the pump turns ON, that is an example of:',
        options: [
          'Input',
          'Output',
          'Variable',
          'Sequencing',
        ],
        answer: 1,
      ),
      QuizQuestion(
        question: 'Which device can be used as an input device?',
        options: [
          'Soil moisture sensor',
          'LED light',
          'Water pump',
          'Speaker output',
        ],
        answer: 0,
      ),
    ],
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
    quizQuestions: [
      QuizQuestion(
        question: 'What is a variable used for?',
        options: [
          'To store data',
          'To delete data',
          'To stop the program',
          'To repeat the screen',
        ],
        answer: 0,
      ),
      QuizQuestion(
        question: 'In moisture = 40, what is the variable name?',
        options: [
          '40',
          '=',
          'moisture',
          'dry',
        ],
        answer: 2,
      ),
      QuizQuestion(
        question: 'Which variable type stores text?',
        options: [
          'Integer',
          'String',
          'Loop',
          'Output',
        ],
        answer: 1,
      ),
      QuizQuestion(
        question: 'Which is a good variable name?',
        options: [
          'soil moisture',
          '123moisture',
          'if',
          'soilMoisture',
        ],
        answer: 3,
      ),
      QuizQuestion(
        question: 'What happens when count = count + 1?',
        options: [
          'The value of count increases',
          'The value of count disappears',
          'The program stops',
          'The variable becomes text',
        ],
        answer: 0,
      ),
    ],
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
    example:
        'moisture = 40\n\n'
        'IF moisture < 50\n'
        '  TURN ON pump\n'
        'ELSE\n'
        '  TURN OFF pump\n'
        'END',
    agricultureExample:
        'In agriculture, conditionals can be used to decide when to water plants.\n\n'
        'Example:\n'
        '• If the soil is dry, water the plants\n'
        '• If the soil is wet, do not water the plants\n\n'
        'This helps prevent overwatering and ensures plants grow properly.',
    quizQuestions: [
      QuizQuestion(
        question: 'What does a conditional help a program do?',
        options: [
          'Make decisions',
          'Store only text',
          'Repeat forever',
          'Remove all output',
        ],
        answer: 0,
      ),
      QuizQuestion(
        question: 'Which keyword is commonly used in conditionals?',
        options: [
          'START',
          'IF',
          'COUNT',
          'INPUT',
        ],
        answer: 1,
      ),
      QuizQuestion(
        question: 'If moisture < 50, what should happen in the example?',
        options: [
          'Pump turns ON',
          'Pump turns OFF',
          'Program closes',
          'Variable is deleted',
        ],
        answer: 0,
      ),
      QuizQuestion(
        question: 'What does ELSE mean?',
        options: [
          'Run when the IF condition is false',
          'Repeat the same action',
          'Store a number',
          'Start the app',
        ],
        answer: 0,
      ),
      QuizQuestion(
        question: 'Which condition can be used to check dry soil?',
        options: [
          'moisture < 50',
          'pump = ON',
          'START program',
          'OUTPUT LED',
        ],
        answer: 0,
      ),
    ],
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
    example:
        'WHILE true\n'
        '  READ soil moisture\n'
        '  IF moisture < 50\n'
        '    TURN ON pump\n'
        '  ELSE\n'
        '    TURN OFF pump\n'
        '  WAIT 5 seconds\n'
        'END',
    agricultureExample:
        'In agriculture, loops can be used to continuously monitor conditions.\n\n'
        'Example:\n'
        '• The system checks soil moisture every few seconds\n'
        '• If the soil is dry, it activates watering\n'
        '• This process repeats automatically\n\n'
        'This ensures plants are always monitored without manual checking.',
    quizQuestions: [
      QuizQuestion(
        question: 'What does a loop do?',
        options: [
          'Repeats instructions',
          'Stores text only',
          'Deletes variables',
          'Shows one image only',
        ],
        answer: 0,
      ),
      QuizQuestion(
        question: 'Why are loops useful?',
        options: [
          'They save time and code',
          'They stop all programs',
          'They remove input',
          'They make variables invalid',
        ],
        answer: 0,
      ),
      QuizQuestion(
        question: 'Which loop is mentioned in the module?',
        options: [
          'WHILE loop',
          'IMAGE loop',
          'COLOR loop',
          'SCREEN loop',
        ],
        answer: 0,
      ),
      QuizQuestion(
        question: 'How can loops help in agriculture?',
        options: [
          'By checking soil moisture continuously',
          'By deleting sensor values',
          'By stopping plant growth',
          'By ignoring conditions',
        ],
        answer: 0,
      ),
      QuizQuestion(
        question: 'What does WHILE true usually mean?',
        options: [
          'Repeat continuously',
          'Run only once',
          'Delete the program',
          'Store a string',
        ],
        answer: 0,
      ),
    ],
  ),
];