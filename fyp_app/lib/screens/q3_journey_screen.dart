import 'package:flutter/material.dart';
import 'package:fyp_app/app_state.dart';
import 'package:fyp_app/screens/theory_lesson_screen.dart';
import 'package:fyp_app/data/theory_lesson_bank.dart';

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
                subtitle: 'Coming soon',
                icon: Icons.bolt,
              ),

              // Lesson 3
              _buildJourneyNode(
                title: 'Transfer Functions & Frequency Response',
                subtitle: 'Coming soon',
                icon: Icons.show_chart,
              ),

              // Simulator
              _buildJourneyNode(
                title: 'AC Circuit Simulator',
                subtitle: 'Coming soon',
                icon: Icons.science_outlined,
              ),

              // Guided PYP
              _buildJourneyNode(
                title: 'Guided PYP',
                subtitle: 'Coming soon',
                icon: Icons.description_outlined,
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
    VoidCallback? onTap,
  }) {
    return Card(
      child: ListTile(
        enabled: onTap != null,
        onTap: onTap,

        leading: CircleAvatar(
          backgroundColor: completed
              ? Colors.green.shade100
              : Colors.grey.shade200,

          child: Icon(
            completed ? Icons.check : icon,
          ),
        ),

        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text(subtitle),

        trailing: Icon(
          onTap == null
              ? Icons.lock_outline
              : Icons.chevron_right,
        ),
      ),
    );
  }
}