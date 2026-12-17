import 'package:flutter/material.dart';
import 'package:fyp_app/app_state.dart';
import 'package:fyp_app/screens/rc_transient_simulator_screen.dart';
import 'package:fyp_app/screens/guided_pyp_screen.dart';
import 'package:fyp_app/data/guided_question_bank.dart';
import 'package:fyp_app/screens/theory_lesson_screen.dart';
import 'package:fyp_app/data/theory_lesson_bank.dart';
import 'package:fyp_app/screens/checkpoint_screen.dart';
import 'package:fyp_app/data/checkpoint_bank.dart';

class Q2JourneyScreen extends StatelessWidget {
  const Q2JourneyScreen({super.key});

  @override
 Widget build(BuildContext context) {
  return AnimatedBuilder(
    animation: appState,
    builder: (context, child) => Scaffold(
      body: SafeArea(
        child: ListView( //place widgets vert and allow scrolling
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context); //go back to previous screen
                  },
                  icon: const Icon(Icons.arrow_back),
                ),

                const SizedBox(width: 4),

                const Expanded(
                  child: Text(
                    'Q2 Mastery',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 4),

            const Text(
              'Transient & Switching Analysis',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              'Learning progress',
              style: TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 8),

            LinearProgressIndicator(
              value: appState.q2LearningProgress,
              minHeight: 8,
            ),

            const SizedBox(height: 6),

            Align(
              alignment: Alignment.centerRight,
              child: Text(
                '${(appState.q2LearningProgress * 100).round()}%',
                style: const TextStyle(
                  fontSize: 12,
                ),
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
            const SizedBox(height: 22),

            _buildJourneyNode(
              context: context,
              title: 'Capacitor & Inductor Basics',
              subtitle: 'Review energy storage elements',
              icon: Icons.school_outlined,
              completed: appState.isLessonCompleted(
              TheoryLessonBank.energyStorageBasics.id,
            ),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TheoryLessonScreen(
                      lesson: TheoryLessonBank.energyStorageBasics,
                    ),
                  ),
                );
              },
            ),
            _buildJourneyNode(
            context: context,
            title: 'Initial & Final Conditions',
            subtitle: 'Understand behaviour before and after switching',
            icon: Icons.swap_horiz,

            completed: appState.isLessonCompleted( TheoryLessonBank.initialFinalConditions.id, ),
            locked: !appState.isLessonCompleted( TheoryLessonBank.energyStorageBasics.id, ),

            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TheoryLessonScreen(
                    lesson: TheoryLessonBank.initialFinalConditions,
                  ),
                ),
              );
            },
          ),

          // Lesson 3 — Time Constant
          _buildJourneyNode(
            context: context,
            title: 'Time Constant',
            subtitle: 'Understand how τ affects transient response',
            icon: Icons.schedule,

            completed: appState.isLessonCompleted( TheoryLessonBank.timeConstant.id, ),
            locked: !appState.isLessonCompleted( TheoryLessonBank.initialFinalConditions.id, ),

            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TheoryLessonScreen(
                    lesson: TheoryLessonBank.timeConstant,
                  ),
                ),
              );
            },
          ),

          // Interactive Simulator
          _buildJourneyNode(
            context: context,
            title: 'RC Transient Simulator',
            subtitle: 'Explore capacitor charging and discharging',
            icon: Icons.science_outlined,
            completed: false,

            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const RcTransientSimulatorScreen(),
                ),
              );
            },
          ),

          _buildConnector(),

          // Past Year Paper Practice
          _buildJourneyNode(
            context: context,
            title: 'Guided PYP',
            subtitle: '2025/26 Semester 2 — Q2(a)',
            icon: Icons.description_outlined,

            completed: appState.isQuestionCompleted(
              GuidedQuestionBank.q2Rc.id,
            ),

            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const GuidedPypScreen(
                    question: GuidedQuestionBank.q2Rc,
                  ),
                ),
              );
            },
          ),

          _buildConnector(),

          // Final Checkpoint
          _buildJourneyNode(
  context: context,
  title: 'Q2 Checkpoint',
  subtitle: 'Test your understanding independently',
  icon: Icons.emoji_events_outlined,

  completed: appState.isCheckpointPassed(
    CheckpointBank.q2Checkpoint.id,
  ),

  // Unlock after completing all three theory lessons.
  locked: !(
    appState.isLessonCompleted(
      TheoryLessonBank.energyStorageBasics.id,
    ) &&
    appState.isLessonCompleted(
      TheoryLessonBank.initialFinalConditions.id,
    ) &&
    appState.isLessonCompleted(
      TheoryLessonBank.timeConstant.id,
    )
  ),

  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CheckpointScreen(
          checkpoint: CheckpointBank.q2Checkpoint,
        ),
      ),
    );
  },
),
                        ],
                      ),
                    ),
                  ),  
                );
              }
            }
           Widget _buildJourneyNode({
              required BuildContext context,
              required String title,
              required String subtitle,
              required IconData icon,
              required bool completed,
              bool locked = false,
              VoidCallback? onTap,
            }) {
              return Card(
                child: ListTile(

                  // IMPORTANT: Executes the navigation function when tapped.
                  onTap: locked ? null : onTap,

                  leading: CircleAvatar(
                    backgroundColor: completed
                        ? Colors.green.shade100
                        : locked
                            ? Colors.grey.shade200
                            : Theme.of(context).colorScheme.primaryContainer,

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
                    locked ? 'Locked' : subtitle,
                  ),

                  trailing: Icon(
                    locked
                        ? Icons.lock_outline
                        : Icons.chevron_right,
                  ),
                ),
              );
            }
            Widget _buildConnector() {
            return Padding(
              padding: const EdgeInsets.only(
                left: 28,
              ),
              child: Container(
                width: 2,
                height: 28,
                color: Colors.grey.shade300,
              ),
            );
          }