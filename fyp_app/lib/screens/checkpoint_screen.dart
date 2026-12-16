import 'package:flutter/material.dart';
import 'package:fyp_app/models/checkpoint.dart';
import 'package:fyp_app/models/guided_question.dart';
import 'package:fyp_app/app_state.dart';

class CheckpointScreen extends StatefulWidget {
  final Checkpoint checkpoint;

  const CheckpointScreen({
    super.key,
    required this.checkpoint,
  });

  @override
  State<CheckpointScreen> createState() =>
      _CheckpointScreenState();
}

class _CheckpointScreenState
    extends State<CheckpointScreen> {

  // Track the current question.
  int currentQuestion = 0;

  // Store the student's MCQ answers.
  final Map<int, int> selectedAnswers = {};

  // Store the student's numerical answers.
  final Map<int, String> numericalAnswers = {};

  @override
  Widget build(BuildContext context) {

    final checkpoint = widget.checkpoint;
    final question = checkpoint.questions[currentQuestion];

    return Scaffold(
      appBar: AppBar(
        title: Text(checkpoint.title),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          Text(checkpoint.description),

          const SizedBox(height: 24),

          Text(
            'Question ${currentQuestion + 1}'
            ' of ${checkpoint.questions.length}',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          LinearProgressIndicator(
            value: (currentQuestion + 1) /
                checkpoint.questions.length,
            minHeight: 8,
          ),

          const SizedBox(height: 24),

          Text(
            question.question,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 24),

// Display the appropriate answer input.
if (question.isNumerical)
  TextFormField(
    key: ValueKey(currentQuestion),

    // Retrieve the previously entered answer.
    initialValue: numericalAnswers[currentQuestion] ?? '',

    keyboardType: const TextInputType.numberWithOptions(
      decimal: true,
      signed: true,
    ),

    decoration: InputDecoration(
      labelText: 'Enter your answer',
      suffixText: question.unit,
      border: const OutlineInputBorder(),
    ),

    onChanged: (value) {
      numericalAnswers[currentQuestion] = value;
    },
  )
else
  ...List.generate(question.options.length, (index) {
    final isSelected =
        selectedAnswers[currentQuestion] == index;

    return Card(
      child: ListTile(
        leading: Icon(
          isSelected
              ? Icons.radio_button_checked
              : Icons.radio_button_unchecked,
        ),

        title: Text(question.options[index]),

        selected: isSelected,

        onTap: () {
          setState(() {
            selectedAnswers[currentQuestion] = index;
          });
        },
      ),
    );
  }),
  const SizedBox(height: 28),

// Question navigation
Row(
  children: [
    Expanded(
      child: OutlinedButton(
        onPressed: currentQuestion == 0
            ? null
            : () {
                setState(() {
                  currentQuestion--;
                });
              },

        child: const Text('Previous'),
      ),
    ),

    const SizedBox(width: 12),

    Expanded(
      child: FilledButton(
        onPressed: () {
          if (currentQuestion <
              checkpoint.questions.length - 1) {

            setState(() {
              currentQuestion++;
            });

          } else {
            _submitCheckpoint();
          }
        },

        child: Text(
          currentQuestion == checkpoint.questions.length - 1
              ? 'Submit'
              : 'Next',
        ),
      ),
    ),
  ],
),
        ],
      ),
    );
  }
    void _submitCheckpoint() {
  final checkpoint = widget.checkpoint;

  int correctCount = 0;

  // Go through every question.
  for (int i = 0; i < checkpoint.questions.length; i++) {

    final question = checkpoint.questions[i];

    if (question.isNumerical) {

      // Retrieve and convert the numerical answer.
      final enteredValue = double.tryParse(
        numericalAnswers[i]?.trim() ?? '',
      );

      // Prevent submission if the answer is invalid.
      if (enteredValue == null || !enteredValue.isFinite) {
        setState(() {
          currentQuestion = i;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Please enter a valid answer for Question ${i + 1}.',
            ),
          ),
        );

        return;
      }

      // Check whether the answer is within tolerance.
      if ((enteredValue - question.numericAnswer!).abs()
          <= question.tolerance) {
        correctCount++;
      }

    } else {

      // Prevent submission if an MCQ is unanswered.
      if (!selectedAnswers.containsKey(i)) {
        setState(() {
          currentQuestion = i;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Please answer Question ${i + 1}.',
            ),
          ),
        );

        return;
      }

      // Check the selected MCQ answer.
      if (selectedAnswers[i] == question.correctOption) {
        correctCount++;
      }
    }
  }

  // Calculate the final score.
  final double score =
      correctCount / checkpoint.questions.length;

  // Determine whether the student passed.
  final bool passed = score >= checkpoint.passingScore;

  // Record the checkpoint result in shared appState.
    final earnedXp = appState.recordCheckpointResult(
      checkpointId: checkpoint.id,
      score: score,
      passingScore: checkpoint.passingScore,
      xpReward: checkpoint.xpReward,
    );

    // Display results and the actual XP earned.
    _showResults(correctCount, score, passed, earnedXp);
    } // Closes _submitCheckpoint()

// Check whether a student's answer is correct.
bool _isAnswerCorrect(int index) {
  final question = widget.checkpoint.questions[index];

  if (question.isNumerical) {
    final enteredValue = double.tryParse(
      numericalAnswers[index]?.trim() ?? '',
    );

    if (enteredValue == null || !enteredValue.isFinite) {
      return false;
    }

    return (enteredValue - question.numericAnswer!).abs()
        <= question.tolerance;
  }

  return selectedAnswers[index] == question.correctOption;
}
// Retrieve the student's submitted answer.
String _getStudentAnswer(int index, QuestionStep question) {
  if (question.isNumerical) {
    return '${numericalAnswers[index] ?? ''} ${question.unit}';
  }

  final selected = selectedAnswers[index];

  if (selected == null) {
    return 'Not answered';
  }

  return question.options[selected];
}

// Retrieve the correct answer.
String _getCorrectAnswer(QuestionStep question) {
  if (question.isNumerical) {
    return '${question.numericAnswer} ${question.unit}';
  }

  return question.options[question.correctOption!];
}
// Display a review of all checkpoint answers.
void _showAnswerReview() {
  final questions = widget.checkpoint.questions;

  showDialog(
    context: context,
    builder: (reviewContext) {
      return AlertDialog(
        title: const Text('Review Answers'),

        content: SizedBox(
            width: 500,
            height: MediaQuery.of(context).size.height * 0.55,
            child: ListView.builder(
            shrinkWrap: true,
            itemCount: questions.length,

            itemBuilder: (context, index) {
              final question = questions[index];
              final isCorrect = _isAnswerCorrect(index);

              return Card(
                color: isCorrect
                    ? Colors.green.shade50
                    : Colors.red.shade50,

                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [
                      Row(
                        children: [
                          Icon(
                            isCorrect
                                ? Icons.check_circle
                                : Icons.cancel,

                            color: isCorrect
                                ? Colors.green
                                : Colors.red,
                          ),

                          const SizedBox(width: 8),

                          Text(
                            'Question ${index + 1}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      Text(question.question),

                      const SizedBox(height: 12),

                      Text(
                        'Your answer: '
                        '${_getStudentAnswer(index, question)}',
                      ),

                      Text(
                        'Correct answer: '
                        '${_getCorrectAnswer(question)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 12),

                      const Text(
                        'Explanation',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(question.explanation),
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(reviewContext);
            },
            child: const Text('Close Review'),
          ),
        ],
      );
    },
    );
}

void _showResults(
  int correctCount,
  double score,
  bool passed,
  int earnedXp,
) {
  showDialog(
    context: context,
    barrierDismissible: false,

    builder: (dialogContext) {
      return AlertDialog(

        title: Text(
          passed
              ? 'Checkpoint Passed! 🎉'
              : 'Keep Practising!',
        ),

        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            Text(
              '${(score * 100).round()}%',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: passed ? Colors.green : Colors.orange,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              '$correctCount out of '
              '${widget.checkpoint.questions.length} correct',
            ),

            const SizedBox(height: 12),

            Text(
              'Passing score: '
              '${(widget.checkpoint.passingScore * 100).round()}%',
            ),
            const SizedBox(height: 12),

// Display the student's personal best.
Text(
  'Personal best: '
  '${(appState.bestCheckpointScore(widget.checkpoint.id) * 100).round()}%',
  style: const TextStyle(
    fontWeight: FontWeight.bold,
  ),
),

const SizedBox(height: 12),

// Display XP earned during this attempt.
Text(
  '+$earnedXp XP earned',
  style: TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: earnedXp > 0 ? Colors.green : Colors.grey,
  ),
),

            const SizedBox(height: 16),

            Text(
              passed
                  ? 'You have successfully passed this checkpoint.'
                  : 'Review the concepts and try again.',
              textAlign: TextAlign.center,
            ),
          ],
        ),

        actions: [
          TextButton(
  onPressed: _showAnswerReview,
  child: const Text('Review Answers'),
),

          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);

              // Start a fresh attempt.
              setState(() {
                currentQuestion = 0;
                selectedAnswers.clear();
                numericalAnswers.clear();
              });
            },
            child: const Text('Try Again'),
          ),

          FilledButton(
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