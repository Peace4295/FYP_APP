import 'package:flutter/material.dart';
import 'package:fyp_app/screens/guided_pyp_screen.dart';
import 'package:fyp_app/data/guided_question_bank.dart';

class PypDrillScreen extends StatefulWidget {
  const PypDrillScreen({super.key});

  @override
  State<PypDrillScreen> createState() => _PypDrillScreenState();
}

class _PypDrillScreenState extends State<PypDrillScreen> {
  // ------------------------------------------------------------
  // SELECTED YEAR
  // ------------------------------------------------------------
  // 0 = AY2023/24
  // 1 = AY2024/25
  // 2 = AY2025/26
  int selectedYear = 2;

  final List<String> years = const [
    '2023/24',
    '2024/25',
    '2025/26',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // --------------------------------------------------
            // PAGE TITLE
            // --------------------------------------------------
            const Text(
              'Past Year Papers',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Practice Questions 1 to 3 from recent EE2101 papers.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

            // --------------------------------------------------
            // YEAR SELECTOR
            // --------------------------------------------------
            Row(
              children: List.generate(
                years.length,
                (index) {
                  final bool isSelected = selectedYear == index;

                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: index < years.length - 1 ? 8 : 0,
                      ),

                      child: ChoiceChip(
                        label: Text(years[index]),

                        selected: isSelected,

                        onSelected: (_) {
                          setState(() {
                            selectedYear = index;
                          });
                        },
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 28),

            // --------------------------------------------------
            // SEMESTER 1
            // --------------------------------------------------
            _buildSemesterSection(
              semesterTitle: 'Semester 1',
              semesterNumber: 1,
            ),

            const SizedBox(height: 24),

            // --------------------------------------------------
            // SEMESTER 2
            // --------------------------------------------------
            _buildSemesterSection(
              semesterTitle: 'Semester 2',
              semesterNumber: 2,
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // SEMESTER SECTION
  // ============================================================
  Widget _buildSemesterSection({
    required String semesterTitle,
    required int semesterNumber,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          semesterTitle,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        _buildQuestionTile(
          questionNumber: 1,
          semesterNumber: semesterNumber,
        ),

        const SizedBox(height: 10),

        _buildQuestionTile(
          questionNumber: 2,
          semesterNumber: semesterNumber,
        ),

        const SizedBox(height: 10),

        _buildQuestionTile(
          questionNumber: 3,
          semesterNumber: semesterNumber,
        ),
      ],
    );
  }

  // ============================================================
  // QUESTION TILE
  // ============================================================
  Widget _buildQuestionTile({
    required int questionNumber,
    required int semesterNumber,
  }) {
    // ----------------------------------------------------------
    // MVP AVAILABILITY RULE
    // ----------------------------------------------------------
    //
    // For the interim MVP, only:
    //
    // AY2025/26
    // Semester 2
    // Q1
    //
    // is fully implemented.
    //
    // Everything else is shown as "Coming soon".
    // Find questions matching the selected year,
    // semester and question number.
    final matchingQuestions =
        GuidedQuestionBank.allQuestions.where((question) {
      return question.year == years[selectedYear] &&
          question.semester == semesterNumber &&
          question.masteryGroup == questionNumber;
    }).toList();

    // Available if at least one matching question exists.
    final bool isAvailable = matchingQuestions.isNotEmpty;

    return Card(
      child: ListTile(
        leading: CircleAvatar(
          child: Text(
            'Q$questionNumber',
          ),
        ),

        title: Text(
          'Question $questionNumber',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text(
          isAvailable
              ? 'Guided practice available'
              : 'Coming soon',
        ),

        trailing: Icon(
          isAvailable
              ? Icons.chevron_right
              : Icons.lock_outline,
        ),

        // ------------------------------------------------------
        // NAVIGATION
        // ------------------------------------------------------
        onTap: isAvailable
            ? () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => GuidedPypScreen(
                    question: matchingQuestions.first,
                  ),
                  ),
                );
              }
            : () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'This Past Year Paper question will be added later.',
                    ),
                  ),
                );
              },
      ),
    );
  }
}