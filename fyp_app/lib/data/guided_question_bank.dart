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
      // TEMPORARY — testing numerical input
QuestionStep.numerical(
  question: 'Given R₁ = 2 kΩ and R₂ = 8 kΩ, '
      'calculate the voltage gain of an ideal '
      'non-inverting amplifier.',

  numericAnswer: 5.0,
  tolerance: 0.01,
  unit: 'V/V',

  explanation:
      'Av = 1 + R₂/R₁\n\n'
      'Av = 1 + 8/2 = 5',
),
    ],
  );

  // List of all available guided questions.
  static const List<GuidedQuestion> allQuestions = [
    q1OpAmp,
  ];
}