import 'package:flutter/material.dart';
import 'package:fyp_app/models/theory_lesson.dart';
import 'package:fyp_app/app_state.dart';

class TheoryLessonScreen extends StatefulWidget {

  final TheoryLesson lesson;

  const TheoryLessonScreen({
    super.key,
    required this.lesson,
  });

  @override
  State<TheoryLessonScreen> createState() =>
      _TheoryLessonScreenState();
}

class _TheoryLessonScreenState
    extends State<TheoryLessonScreen> {

  // Track which section the student is reading.
  int currentSection = 0;

  @override
  Widget build(BuildContext context) {

    final lesson = widget.lesson;
    final section = lesson.sections[currentSection];

    return Scaffold(
      appBar: AppBar(
        title: Text(lesson.title),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [

  // Lesson progress
  Text(
    'Section ${currentSection + 1} of ${lesson.sections.length}',
    style: const TextStyle(
      fontWeight: FontWeight.bold,
    ),
  ),

  const SizedBox(height: 8),

  LinearProgressIndicator(
    value: (currentSection + 1) / lesson.sections.length,
    minHeight: 8,
  ),

  const SizedBox(height: 28),

  // Section heading
  Text(
    section.heading,
    style: const TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
    ),
  ),

  const SizedBox(height: 16),

  // Section content
  Text(
    section.content,
    style: const TextStyle(
      fontSize: 16,
      height: 1.5,
    ),
  ),

  // Display formula if available
  if (section.formula != null) ...[
    const SizedBox(height: 20),

    Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Text(
            section.formula!,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    ),
  ],

  // Display diagram if available
  if (section.imagePath != null) ...[
    const SizedBox(height: 20),

    Image.asset(
      section.imagePath!,
      height: 180,
      fit: BoxFit.contain,
    ),
  ],

  const SizedBox(height: 32),

  // Navigation buttons
  Row(
    children: [

      Expanded(
        child: OutlinedButton(
          onPressed: currentSection == 0
              ? null
              : () {
                  setState(() {
                    currentSection--;
                  });
                },
          child: const Text('Previous'),
        ),
      ),

      const SizedBox(width: 12),

      Expanded(
        child: FilledButton(
          onPressed: () {
            if (currentSection <
                lesson.sections.length - 1) {
              setState(() {
                currentSection++;
              });
            } else {
              _completeLesson();
            }
          },

          child: Text(
            currentSection == lesson.sections.length - 1
                ? 'Finish Lesson'
                : 'Next Section',
          ),
        ),
      ),
    ],
  ),
],
      ),
    );
    
  }
  void _completeLesson() {

  final previousXp = appState.xp;

  // Record lesson completion.
  appState.completeLesson(widget.lesson.id);

  final earnedXp = appState.xp - previousXp;

  showDialog(
    context: context,
    barrierDismissible: false,

    builder: (dialogContext) {
      return AlertDialog(
        title: const Text('Lesson Complete! 🎉'),

        content: Text(
          'You completed ${widget.lesson.title}.\n\n'
          '+$earnedXp XP earned!\n'
          'Keep up the good work!',
        ),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.pop(context);
            },
            child: const Text('Done'),
          ),
        ],
      );
    },
  );
}
}