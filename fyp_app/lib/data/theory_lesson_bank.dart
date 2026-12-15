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

  // List of available theory lessons.
  static const List<TheoryLesson> allLessons = [
    energyStorageBasics,
  ];
}