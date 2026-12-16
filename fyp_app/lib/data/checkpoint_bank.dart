import 'package:fyp_app/models/checkpoint.dart';
import 'package:fyp_app/models/guided_question.dart';

class CheckpointBank {

  // Q1 Checkpoint — Op-Amp Fundamentals
  static const Checkpoint q1Checkpoint = Checkpoint(

    id: 'q1_checkpoint',
    title: 'Q1 Checkpoint',
    description: 'Test your understanding of ideal op-amps.',
    masteryGroup: 1,

    passingScore: 0.80,
    xpReward: 30,

    questions: [

      // Question 1 — Ideal op-amp assumptions
      QuestionStep(
        question:
            'What is the input resistance of an ideal op-amp?',

        options: [
          'Zero',
          'Infinite',
          'Equal to the feedback resistance',
          '1 Ω',
        ],

        correctOption: 1,

        explanation:
            'An ideal op-amp has infinite input resistance. '
            'Therefore, no current flows into its input terminals.',
      ),

      // Question 2 — Inverting amplifier
      QuestionStep.numerical(
        question:
            'An ideal inverting amplifier has '
            'R₁ = 2 kΩ, R₂ = 10 kΩ and Vin = 0.5 V.\n\n'
            'Calculate the output voltage.',

        numericAnswer: -2.5,
        tolerance: 0.01,
        unit: 'V',

        explanation:
            'Av = −R₂/R₁ = −10/2 = −5\n\n'
            'Vout = Av × Vin = −5 × 0.5 = −2.5 V.',
      ),

      // Question 3 — Non-inverting amplifier
      QuestionStep.numerical(
        question:
            'An ideal non-inverting amplifier has '
            'R₁ = 2 kΩ and R₂ = 6 kΩ.\n\n'
            'Calculate its voltage gain.',

        numericAnswer: 4.0,
        tolerance: 0.01,
        unit: 'V/V',

        explanation:
            'Av = 1 + R₂/R₁\n\n'
            'Av = 1 + 6/2 = 4.',
      ),

      // Question 4 — Virtual short
      QuestionStep(
        question:
            'For an ideal op-amp operating linearly '
            'with negative feedback, which statement '
            'is correct?',

        options: [
          'V+ is always zero',
          'V+ = V−',
          'Vout is always zero',
          'Current flows between both input terminals',
        ],

        correctOption: 1,

        explanation:
            'Under ideal linear operation with negative '
            'feedback, the input terminal voltages are equal. '
            'This is known as the virtual short concept.',
      ),

      // Question 5 — Circuit behaviour
      QuestionStep(
        question:
            'For a standard non-inverting amplifier, '
            'what happens to the voltage gain when R₂ '
            'increases while R₁ remains constant?',

        options: [
          'The gain decreases',
          'The gain becomes negative',
          'The gain increases',
          'The gain remains unchanged',
        ],

        correctOption: 2,

        explanation:
            'Av = 1 + R₂/R₁.\n\n'
            'Increasing R₂ increases the voltage gain.',
      ),
    ],
  );

// Q2 Checkpoint — Transient & Switching Analysis
static const Checkpoint q2Checkpoint = Checkpoint(

  id: 'q2_checkpoint',
  title: 'Q2 Checkpoint',
  description: 'Test your understanding of transient analysis.',
  masteryGroup: 2,

  passingScore: 0.80,
  xpReward: 30,

  questions: [

    // Question 1 — DC steady-state behaviour
    QuestionStep(
      question:
          'How does an ideal capacitor behave under '
          'DC steady-state conditions?',

      options: [
        'Short circuit',
        'Open circuit',
        'Voltage source',
        'Current source',
      ],

      correctOption: 1,

      explanation:
          'At DC steady state, capacitor voltage is '
          'constant. Therefore, iC = C × dvC/dt = 0, '
          'and the capacitor behaves as an open circuit.',
    ),

    // Question 2 — RC time constant
    QuestionStep.numerical(
      question:
          'An RC circuit has R = 5 kΩ and '
          'C = 200 μF.\n\n'
          'Calculate its time constant in seconds.',

      numericAnswer: 1.0,
      tolerance: 0.01,
      unit: 's',

      explanation:
          'τ = RC\n\n'
          'τ = (5000)(200 × 10⁻⁶)\n'
          'τ = 1 second.',
    ),

    // Question 3 — Switching conditions
    QuestionStep(
      question:
          'Which quantity cannot change instantaneously '
          'when an ideal inductor has finite voltage '
          'across its terminals?',

      options: [
        'Inductor voltage',
        'Inductor current',
        'Resistor voltage',
        'Resistor current',
      ],

      correctOption: 1,

      explanation:
          'Inductor current is continuous under finite '
          'voltage conditions because vL = L × diL/dt.',
    ),

    // Question 4 — Capacitor charging
    QuestionStep.numerical(
      question:
          'An initially uncharged capacitor charges '
          'towards a supply voltage of 10 V.\n\n'
          'Calculate its voltage after one time constant.',

      numericAnswer: 6.3212,
      tolerance: 0.02,
      unit: 'V',

      explanation:
          'Vc(t) = Vs(1 − e^(−t/τ))\n\n'
          'At t = τ:\n'
          'Vc = 10(1 − e⁻¹)\n'
          'Vc ≈ 6.32 V.',
    ),

    // Question 5 — Effect of resistance
    QuestionStep(
      question:
          'What happens to the charging speed of an RC '
          'circuit if resistance doubles while '
          'capacitance remains unchanged?',

      options: [
        'The capacitor charges faster',
        'The capacitor charges more slowly',
        'The charging speed remains unchanged',
        'The final capacitor voltage doubles',
      ],

      correctOption: 1,

      explanation:
          'Since τ = RC, doubling resistance doubles '
          'the time constant. The capacitor takes longer '
          'to approach its final voltage.',
    ),
  ],
);
  // List of available checkpoints.
  static const List<Checkpoint> allCheckpoints = [
    q1Checkpoint,
    q2Checkpoint,
  ];
}