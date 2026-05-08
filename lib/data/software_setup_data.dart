import '../models/software_setup_step.dart';

const List<SoftwareSetupStep> softwareSetupSteps = [
  SoftwareSetupStep(
    title: 'Step 1: Open MakeCode Editor',
    explanation:
        'Open the Microsoft MakeCode Editor in your browser. This is where students will create the micro:bit program using blocks.',
    imagePath: null,
  ),

  SoftwareSetupStep(
    title: 'Step 2: Create a New Project',
    explanation:
        'Click New Project, enter a suitable project name such as Auto Plant Watering, and click Create.',
    imagePath: null,
  ),

  SoftwareSetupStep(
    title: 'Step 3: Explore the MakeCode Workspace',
    explanation:
        'The MakeCode workspace contains the simulator, toolbox, programming area, and download button. Students will drag coding blocks into the workspace.',
    imagePath: null,
  ),

  SoftwareSetupStep(
    title: 'Step 4: Open Extensions',
    explanation:
        'Click the settings icon, then choose Extensions. Extensions allow MakeCode to support extra hardware such as REKA:BIT.',
    imagePath: null,
  ),

  SoftwareSetupStep(
    title: 'Step 5: Add REKA:BIT Extension',
    explanation:
        'Search for rekabit and add the REKA:BIT extension. After it loads, new REKA:BIT blocks will appear in MakeCode.',
    imagePath: null,
  ),

  SoftwareSetupStep(
    title: 'Step 6: Start Coding with Blocks',
    explanation:
        'Use blocks such as on start, forever, variables, logic, input, and REKA:BIT blocks to build the auto plant watering program.',
    imagePath: null,
  ),

  SoftwareSetupStep(
    title: 'Step 7: Download Code to micro:bit',
    explanation:
        'Connect the micro:bit or REKA:BIT to the computer using a USB cable, then click Download to transfer the program.',
    imagePath: null,
  ),
];