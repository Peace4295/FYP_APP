import 'package:fyp_app/models/guided_question.dart';

// Local question bank for CircuitMate.
class GuidedQuestionBank {

  // 2025/26 Semester 2 — Q1(a)
  static const GuidedQuestion q1OpAmp = GuidedQuestion(

    id: '2526_s2_q1a',
    year: '2025/26',
    semester: 2,
    questionNumber: 'Q1(a)',
    topic: 'Op-Amp',
    masteryGroup: 1,
    circuitImage: 'assets/circuits/q1_op_amp.png',

    steps: [

      // Step 1 — Identify configuration
      QuestionStep(
        question:
            'Without doing any calculations, determine whether the circuit is inverting or non-inverting.',

        options: [
          'Inverting',
          'Non-inverting',
          'Cannot be determined',
        ],

        correctOption: 1,

        explanation:
            'The input signal is connected to the non-inverting (+) terminal. '
            'The output is fed back to the inverting (-) terminal, creating negative feedback.',
      ),

      // Step 2 — Voltage gain
      QuestionStep(
        question:
            'Which voltage gain expression applies to this ideal non-inverting amplifier?',

        options: [
          'Av = -R₂ / R₁',
          'Av = 1 + R₂ / R₁',
          'Av = R₁ / R₂',
        ],

        correctOption: 1,

        explanation:
            'For an ideal non-inverting amplifier, the closed-loop voltage gain is:\n\n'
            'Av = 1 + R₂ / R₁',
      ),

      // Step 3 — Input resistance
      QuestionStep(
        question:
            'For an ideal op-amp, what is the equivalent input resistance Rin?',

        options: [
          'Rin = R₁',
          'Rin = R₁ + R₂',
          'Rin → ∞',
        ],

        correctOption: 2,

        explanation:
            'An ideal op-amp draws zero current at its input.\n\n'
            'Since Rin = Vin / Iin and Iin = 0, the equivalent input resistance approaches infinity.',
      ),
      
    ],
  );

  // 2025/26 Semester 2 — Q2(a)
static const GuidedQuestion q2Rc = GuidedQuestion(
  id: '2526_s2_q2a',
  year: '2025/26',
  semester: 2,
  questionNumber: 'Q2(a)',
  topic: 'RC Transient Analysis',
  masteryGroup: 2,
  circuitImage: 'assets/circuits/q2_rc.png',

  steps: [

    // Step 1 — Laplace transform
    QuestionStep(
      question:
          'An RC circuit consists of a series resistor R '
          'and a capacitor C connected to ground. '
          'The output is measured across the capacitor. '
          'The input is a unit step with zero initial conditions.\n\n'
          'What is Vin(s)?',

      options: [
        '1',
        '1/s',
        's',
        '1/s²',
      ],

      correctOption: 1,

      explanation:
          'The Laplace transform of a unit step '
          'function is 1/s.',
    ),

    // Step 2 — Capacitor impedance
    QuestionStep(
      question:
          'What is the impedance of the capacitor '
          'in the s-domain?',

      options: [
        'sC',
        'C/s',
        '1/(sC)',
        's/C',
      ],

      correctOption: 2,

      explanation:
          'With zero initial conditions, '
          'the capacitor impedance is Zc = 1/(sC).',
    ),

    // Step 3 — Voltage divider
    QuestionStep(
      question:
          'Since the output is measured across the '
          'capacitor, which voltage divider expression '
          'should be used?',

      options: [
        'Vout = Vin × R/(R + Zc)',
        'Vout = Vin × Zc/(R + Zc)',
        'Vout = Vin × (R + Zc)',
      ],

      correctOption: 1,

      explanation:
          'The output is measured across the capacitor. '
          'Therefore, Zc must be in the numerator.',
    ),

    // Step 4 — Output in s-domain
    QuestionStep(
      question:
          'Substitute Vin(s) = 1/s and Zc = 1/(sC). '
          'What is the simplified expression for Vout(s)?',

      options: [
        '1/(1 + sRC)',
        '1/[s(1 + sRC)]',
        's/(1 + sRC)',
        '1/(sRC)',
      ],

      correctOption: 1,

      explanation:
          'Vout(s) = (1/s) × [1/(sC)] '
          '/ [R + 1/(sC)]\n\n'
          'Simplifying gives:\n'
          'Vout(s) = 1/[s(1 + sRC)].',
    ),

    // Step 5 — Partial fractions
    QuestionStep(
      question:
          'Which partial fraction decomposition '
          'is equivalent to Vout(s)?',

      options: [
        '1/s + 1/(s + 1/RC)',
        '1/s − 1/(s + 1/RC)',
        '1/s − 1/(s + RC)',
      ],

      correctOption: 1,

      explanation:
          'Rewrite Vout(s) using partial fractions:\n\n'
          'Vout(s) = 1/s − 1/(s + 1/RC).',
    ),

    // Step 6 — Inverse Laplace transform
    QuestionStep(
      question:
          'Apply the inverse Laplace transform. '
          'What is Vout(t) for t ≥ 0?',

      options: [
        'e^(−t/RC)',
        '1 + e^(−t/RC)',
        '1 − e^(−t/RC)',
        '1 − e^(−RCt)',
      ],

      correctOption: 2,

      explanation:
          'The inverse Laplace transform of 1/s is 1, '
          'while that of 1/(s + 1/RC) is e^(−t/RC).\n\n'
          'Therefore, Vout(t) = 1 − e^(−t/RC).',
    ),

    // Step 7 — Additional numerical understanding check
    QuestionStep.numerical(
      question:
          'As time approaches infinity, what is the '
          'final capacitor voltage for this unit step input?',

      numericAnswer: 1.0,
      tolerance: 0.01,
      unit: 'V',

      explanation:
          'As t approaches infinity, e^(−t/RC) '
          'approaches zero.\n\n'
          'Therefore, Vout approaches 1 V.',
    ),
  ],
);

  // List of all available guided questions.
  static const List<GuidedQuestion> allQuestions = [
    q1OpAmp,
    q2Rc,
  ];
}