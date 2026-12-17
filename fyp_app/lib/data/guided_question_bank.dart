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


static const GuidedQuestion q3MaxPower = GuidedQuestion(
  id: '2526_s2_q3b',
  year: '2025/26',
  semester: 2,
  questionNumber: 'Q3(b)',
  topic: 'Maximum Average Power Transfer',
  masteryGroup: 3,
  circuitImage: 'assets/circuits/q3_max_power.png',

  steps: [
    QuestionStep(
      question:
          'The current source operates at 50 Hz. '
          'What is the angular frequency?',
      options: [
        '50 rad/s',
        '157.08 rad/s',
        '314.16 rad/s',
        '628.32 rad/s',
      ],
      correctOption: 2,
      explanation:
          'Angular frequency is ω = 2πf. '
          'Therefore, ω = 2π(50) = 314.16 rad/s.',
    ),

    QuestionStep(
      question:
          'To find the Thévenin impedance seen by R, '
          'how should the independent current source '
          'be deactivated?',
      options: [
        'Replace it with a short circuit',
        'Replace it with an open circuit',
        'Replace it with a resistor',
        'Leave it unchanged',
      ],
      correctOption: 1,
      explanation:
          'An ideal independent current source is '
          'replaced by an open circuit when calculating '
          'Thévenin impedance.',
    ),

    QuestionStep(
      question:
          'The 1.7 mF capacitor and 5 mH inductor '
          'are connected in parallel. What is their '
          'equivalent impedance at 50 Hz?',
      options: [
        'j9.75 Ω',
        '−j9.75 Ω',
        '9.75 Ω',
        'j1.57 Ω',
      ],
      correctOption: 0,
      explanation:
          'The equivalent admittance is '
          'Y = jωC + 1/(jωL). '
          'Substituting the component values gives '
          'Y ≈ −j0.10255 S. '
          'Therefore, Z = 1/Y ≈ j9.75 Ω.',
    ),

    QuestionStep(
      question:
          'What is the Thévenin impedance seen '
          'by the load resistor R?',
      options: [
        '36 Ω',
        'j9.75 Ω',
        '36 − j9.75 Ω',
        '36 + j9.75 Ω',
      ],
      correctOption: 3,
      explanation:
          'The 36 Ω resistor is in series with '
          'the equivalent parallel LC impedance. '
          'Therefore, Zth = 36 + j9.75 Ω.',
    ),

    QuestionStep.numerical(
      question:
          'The load R is restricted to a purely '
          'resistive load. Calculate the resistance '
          'that maximises average power transfer.',
      numericAnswer: 37.30,
      tolerance: 0.05,
      unit: 'Ω',
      explanation:
          'For a purely resistive load, R = |Zth|. '
          'R = √(36² + 9.75²) ≈ 37.30 Ω.',
    ),

    QuestionStep.numerical(
      question:
          'With the load disconnected, calculate '
          'the magnitude of the Thévenin RMS voltage.',
      numericAnswer: 87.76,
      tolerance: 0.1,
      unit: 'V',
      explanation:
          'With the load disconnected, no current flows '
          'through the 36 Ω resistor. '
          'The source current flows through the parallel '
          'LC network. '
          '|Vth| = 9 × 9.7514 ≈ 87.76 V.',
    ),

    QuestionStep.numerical(
      question:
          'Calculate the maximum average power '
          'absorbed by the load resistor.',
      numericAnswer: 52.54,
      tolerance: 0.1,
      unit: 'W',
      explanation:
          'P = |Vth|²R / [(36 + R)² + 9.75²]. '
          'Substituting R = 37.30 Ω and '
          '|Vth| = 87.76 V gives approximately 52.54 W.',
    ),
  ],
);


  // List of all available guided questions.
  static const List<GuidedQuestion> allQuestions = [
    q1OpAmp,
    q2Rc,
    q3MaxPower,
  ];
}