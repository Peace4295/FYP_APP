import 'package:flutter/material.dart';
import 'package:fyp_app/app_state.dart';
import 'package:fyp_app/screens/theory_lesson_screen.dart';
import 'package:fyp_app/data/theory_lesson_bank.dart';
import 'package:fyp_app/screens/rlc_simulator_screen.dart';
import 'package:fyp_app/screens/guided_pyp_screen.dart';
import 'package:fyp_app/data/guided_question_bank.dart';

class Q3JourneyScreen extends StatelessWidget {
  const Q3JourneyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appState,

      builder: (context, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Q3 Mastery'),
          ),

          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [

              const Text(
                'AC & Network Analysis',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'Learning Journey',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // Lesson 1
              _buildJourneyNode(
                title: 'Phasor Fundamentals',
                subtitle: 'Understand sinusoidal signals and phase',
                icon: Icons.school_outlined,

                completed: appState.isLessonCompleted(
                  TheoryLessonBank.phasorBasics.id,
                ),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const TheoryLessonScreen(
                        lesson: TheoryLessonBank.phasorBasics,
                      ),
                    ),
                  );
                },
              ),

              // Lesson 2
              _buildJourneyNode(
                title: 'Complex Impedance & AC Analysis',
                subtitle: 'Understand impedance in AC circuits',
                icon: Icons.bolt,

                completed: appState.isLessonCompleted(
                  TheoryLessonBank.complexImpedance.id,
                ),

                locked: !appState.isLessonCompleted(
                  TheoryLessonBank.phasorBasics.id,
                ),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const TheoryLessonScreen(
                        lesson: TheoryLessonBank.complexImpedance,
                      ),
                    ),
                  );
                },
              ),

              // Lesson 3
              _buildJourneyNode(
                title: 'Transfer Functions & Frequency Response',
                subtitle: 'Understand circuit responses across frequencies',
                icon: Icons.show_chart,

                completed: appState.isLessonCompleted(
                  TheoryLessonBank.transferFunctions.id,
                ),

                locked: !appState.isLessonCompleted(
                  TheoryLessonBank.complexImpedance.id,
                ),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const TheoryLessonScreen(
                        lesson: TheoryLessonBank.transferFunctions,
                      ),
                    ),
                  );
                },
              ),
              // Lesson 4 — Maximum Power Transfer
              _buildJourneyNode(
                title: 'Maximum Power Transfer',
                subtitle: 'Determine the optimal load resistance',
                icon: Icons.electric_bolt,

                completed: appState.isLessonCompleted(
                  TheoryLessonBank.maximumPowerTransfer.id,
                ),

                locked: !appState.isLessonCompleted(
                  TheoryLessonBank.transferFunctions.id,
                ),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const TheoryLessonScreen(
                        lesson: TheoryLessonBank.maximumPowerTransfer,
                      ),
                    ),
                  );
                },
              ),
              // Simulator
              _buildJourneyNode(
                title: 'Series RLC Simulator',
                subtitle: 'Explore impedance, phase and resonance',
                icon: Icons.science_outlined,

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const RlcSimulatorScreen(),
                    ),
                  );
                },
              ),

              // Guided PYP
              _buildJourneyNode(
              title: 'Guided PYP',
              subtitle: '2025/26 Sem 2 · Q3(b)',
              icon: Icons.description_outlined,

              completed: appState.isQuestionCompleted(
                GuidedQuestionBank.q3MaxPower.id,
              ),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const GuidedPypScreen(
                      question: GuidedQuestionBank.q3MaxPower,
                    ),
                  ),
                );
              },
            ),

              // Checkpoint
              _buildJourneyNode(
                title: 'Q3 Checkpoint',
                subtitle: 'Coming soon',
                icon: Icons.emoji_events_outlined,
              ),
            ],
          ),
        );
      },
    );
  }

  // Reusable journey node
  Widget _buildJourneyNode({
  required String title,
  required String subtitle,
  required IconData icon,
  bool completed = false,
  bool locked = false,
  VoidCallback? onTap,
}) {
  return Card(
    child: ListTile(
      enabled: !locked && onTap != null,

      onTap: locked ? null : onTap,

      leading: CircleAvatar(
        backgroundColor: completed
            ? Colors.green.shade100
            : locked || onTap == null
                ? Colors.grey.shade200
                : Colors.indigo.shade100,

        child: Icon(
          completed
              ? Icons.check
              : locked
                  ? Icons.lock_outline
                  : icon,
        ),
      ),

      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),

      subtitle: Text(
        locked
            ? 'Complete the previous theory lesson first'
            : subtitle,
      ),

      trailing: Icon(
        locked
            ? Icons.lock_outline
            : onTap == null
                ? Icons.hourglass_empty
                : Icons.chevron_right,
      ),
    ),
  );
}
}