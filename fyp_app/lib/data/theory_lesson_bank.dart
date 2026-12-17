import 'package:fyp_app/models/theory_lesson.dart';

class TheoryLessonBank {

  // Q2 Lesson 1 — Capacitor & Inductor Basics
  static const TheoryLesson energyStorageBasics =
      TheoryLesson(

    id: 'q2_energy_storage_basics',
    title: 'Capacitor & Inductor Basics',
    description: 'Understand energy storage elements.',
    masteryGroup: 2,

    sections: [

      LessonSection(
        heading: 'What is a capacitor?',
        content:
            'A capacitor stores electrical energy in an '
            'electric field between two conductive plates.\n\n'
            'Capacitance is measured in farads (F).',
        formula: 'Q = CV',
      ),

      LessonSection(
        heading: 'Capacitor voltage and current',
        content:
            'The current through a capacitor depends on '
            'how quickly its voltage changes.\n\n'
            'Capacitor voltage cannot change instantaneously '
            'when current is finite.',
        formula: 'iC(t) = C × dvC(t)/dt',
      ),

      LessonSection(
        heading: 'What is an inductor?',
        content:
            'An inductor stores electrical energy in a '
            'magnetic field when current flows through it.\n\n'
            'Inductance is measured in henries (H).',
        formula: 'vL(t) = L × diL(t)/dt',
      ),

      LessonSection(
        heading: 'DC steady-state behaviour',
        content:
            'Under DC steady-state conditions, an ideal '
            'capacitor behaves as an open circuit, while '
            'an ideal inductor behaves as a short circuit.',
      ),
    ],
  );

  // Q2 Lesson 2 — Initial & Final Conditions
    static const TheoryLesson initialFinalConditions =
        TheoryLesson(

      id: 'q2_initial_final_conditions',
      title: 'Initial & Final Conditions',
      description: 'Understand circuit behaviour during switching.',
      masteryGroup: 2,

      sections: [
        LessonSection(
          heading: 'Before switching: t = 0⁻',
          content:
          'Determine the circuit conditions immediately '
          'before the switch changes position.\n\n'
          'If the circuit has reached DC steady state, '
          'replace capacitors with open circuits and '
          'inductors with short circuits.',
        ),

        LessonSection(
          heading: 'Immediately after switching: t = 0⁺',
          content:
              'Under normal switching conditions, capacitor '
              'voltage and inductor current cannot change '
              'instantaneously.',
          formula: 'vC(0⁺) = vC(0⁻)\n'
              'iL(0⁺) = iL(0⁻)',
        ),

        LessonSection(
          heading: 'Final conditions: t → ∞',
          content:
              'Analyse the circuit after switching when '
              'it reaches a new DC steady state.\n\n'
              'The capacitor behaves as an open circuit, '
              'while the inductor behaves as a short circuit.',
        ),

    LessonSection(
      heading: 'General first-order response',
      content:
          'Once the initial value, final value and time '
          'constant are known, the response of a stable '
          'first-order circuit can be determined.',
      formula:
          'x(t) = x(∞) + [x(0⁺) − x(∞)]e^(−t/τ)',
    ),
  ],
);
// Q2 Lesson 3 — Time Constant
static const TheoryLesson timeConstant = TheoryLesson(

  id: 'q2_time_constant',
  title: 'Time Constant',
  description: 'Understand the speed of transient responses.',
  masteryGroup: 2,

  sections: [
    LessonSection(
      heading: 'What is a time constant?',
      content:
          'The time constant, represented by τ, '
          'determines how quickly a first-order circuit '
          'approaches its final steady-state value.\n\n'
          'A larger time constant means a slower response.',
    ),

    LessonSection(
      heading: 'RC circuit time constant',
      content:
          'For a first-order RC circuit, use the equivalent '
          'resistance seen by the capacitor.\n\n'
          'Resistance must be in ohms and capacitance '
          'must be in farads.',
      formula: 'τ = Req × C',
    ),

    LessonSection(
      heading: 'RL circuit time constant',
      content:
          'For a first-order RL circuit, use the equivalent '
          'resistance seen by the inductor.',
      formula: 'τ = L / Req',
    ),

    LessonSection(
      heading: 'Understanding one time constant',
      content:
          'After one time constant, a first-order response '
          'has completed approximately 63.2% of its total '
          'change towards the final value.\n\n'
          'The remaining difference is approximately 36.8%.',
    ),

    LessonSection(
      heading: 'When is a transient practically complete?',
      content:
          'After approximately five time constants, '
          'a stable first-order response has completed '
          '99.3% of its total change.\n\n'
          'This is commonly treated as reaching '
          'steady state for practical purposes.',
      formula: 'Settling time ≈ 5τ',
    ),
  ],
);

// Q1 Lesson 1 — Op-Amp Basics
static const TheoryLesson opAmpBasics = TheoryLesson(
  id: 'q1_op_amp_basics',
  title: 'Op-Amp Basics',
  description: 'Understand ideal operational amplifiers.',
  masteryGroup: 1,

  sections: [
    LessonSection(
      heading: 'What is an operational amplifier?',
      content:
          'An operational amplifier, or op-amp, '
          'amplifies the voltage difference between '
          'its two input terminals.\n\n'
          'The positive terminal is non-inverting, '
          'while the negative terminal is inverting.',
      formula: 'Vout = A(V+ − V−)',
    ),

    LessonSection(
      heading: 'Ideal op-amp assumptions',
      content:
          'An ideal op-amp has infinite open-loop gain, '
          'infinite input resistance and zero output resistance.\n\n'
          'No current flows into either input terminal.',
      formula: 'i+ = i− = 0',
    ),

    LessonSection(
      heading: 'Negative feedback',
      content:
          'Negative feedback occurs when part of the '
          'output signal is fed back to the inverting terminal.\n\n'
          'It allows the amplifier to achieve a controlled '
          'closed-loop voltage gain.',
    ),

    LessonSection(
      heading: 'Virtual short',
      content:
          'For an ideal op-amp operating in its linear '
          'region with negative feedback, the two input '
          'terminal voltages are equal.\n\n'
          'This does not mean the terminals are physically connected.',
      formula: 'V+ = V−',
    ),
  ],
);
// Q1 Lesson 2 — Amplifier Configurations
static const TheoryLesson amplifierConfigurations =
    TheoryLesson(

  id: 'q1_amplifier_configurations',
  title: 'Inverting vs Non-Inverting',
  description: 'Identify common amplifier configurations.',
  masteryGroup: 1,

  sections: [
    LessonSection(
      heading: 'Inverting amplifier',
      content:
          'The input signal is connected through R₁ '
          'to the inverting terminal.\n\n'
          'The non-inverting terminal is grounded, '
          'and R₂ provides negative feedback.',
      formula: 'Av = −R₂/R₁',
    ),

    LessonSection(
      heading: 'Non-inverting amplifier',
      content:
          'The input signal is connected directly '
          'to the non-inverting terminal.\n\n'
          'The output remains in phase with the input.',
      formula: 'Av = 1 + R₂/R₁',
    ),

    LessonSection(
      heading: 'Calculating output voltage',
      content:
          'Once the closed-loop voltage gain is known, '
          'multiply it by the input voltage to obtain '
          'the output voltage, assuming linear operation.',
      formula: 'Vout = Av × Vin',
    ),

    LessonSection(
      heading: 'Input resistance',
      content:
          'For the standard ideal inverting amplifier, '
          'the input resistance is R₁.\n\n'
          'For the ideal non-inverting amplifier, '
          'the input resistance is infinite.',
      formula: 'Inverting: Rin = R₁\n'
          'Non-inverting: Rin → ∞',
    ),
  ],
);

// Q3 Lesson 1 — Phasor Fundamentals
static const TheoryLesson phasorBasics = TheoryLesson(
  id: 'q3_phasor_basics',
  title: 'Phasor Fundamentals',
  description: 'Understand sinusoidal signals and phasors.',
  masteryGroup: 3,

  sections: [
    LessonSection(
      heading: 'Sinusoidal signals',
      content:
          'Alternating voltage and current can be '
          'represented using sinusoidal functions.\n\n'
          'A sinusoidal signal has an amplitude, '
          'angular frequency and phase angle.',
      formula: 'v(t) = Vm cos(ωt + φ)',
    ),

    LessonSection(
      heading: 'Angular frequency',
      content:
          'Frequency describes the number of cycles '
          'completed per second.\n\n'
          'Angular frequency is measured in radians '
          'per second.',
      formula: 'ω = 2πf',
    ),

    LessonSection(
      heading: 'What is a phasor?',
      content:
          'A phasor represents the magnitude and phase '
          'of a sinusoidal signal at a fixed frequency.\n\n'
          'Phasors simplify steady-state AC circuit '
          'analysis by removing the explicit time '
          'dependence.',
      formula: 'V = Vrms ∠ φ',
    ),

    LessonSection(
      heading: 'Peak and RMS values',
      content:
          'For a sinusoidal signal, the RMS value '
          'is the peak amplitude divided by √2.\n\n'
          'We will use RMS magnitudes and a cosine '
          'reference for our phasors in this lesson.',
      formula: 'Vrms = Vm / √2',
    ),

    LessonSection(
      heading: 'Understanding phase difference',
      content:
          'Phase difference describes the relative '
          'position of two sinusoidal signals of '
          'the same frequency.\n\n'
          'A signal with a larger phase angle leads '
          'a signal with a smaller phase angle '
          'when using the cosine convention.',
    ),
  ],
);

  // List of available theory lessons.
  static const List<TheoryLesson> allLessons = [
  opAmpBasics,
  amplifierConfigurations,
  energyStorageBasics,
  initialFinalConditions,
  timeConstant,
  phasorBasics,
];
}