import 'package:flutter/material.dart';
import 'package:fyp_app/app_state.dart';
import 'package:fyp_app/models/guided_question.dart';
import 'package:fyp_app/data/guided_question_bank.dart';

class GuidedPypScreen extends StatefulWidget {

  final GuidedQuestion question;

  const GuidedPypScreen({
    super.key,
    this.question = GuidedQuestionBank.q1OpAmp,
  });

  @override
  State<GuidedPypScreen> createState() =>
      _GuidedPypScreenState();
}

class _GuidedPypScreenState extends State<GuidedPypScreen> {
  // ------------------------------------------------------------
  // STATE VARIABLES
  // ------------------------------------------------------------

  // Which step of the guided question the student is currently on.
  //
  // 0 = identify op-amp configuration
  // 1 = choose gain formula
  // 2 = determine input resistance
  int currentStep = 0;

  // Stores which answer the student selected.
  //
  // null means no answer has been selected yet.
  int? selectedOption;
  String numericalInput = '';

  // Keeps track of whether the student has checked their answer.
  bool answerChecked = false;

  // Whether the current answer is correct.
  bool isCorrect = false;
  @override
void initState() {
  super.initState();

  // Retrieve previously saved progress.
  currentStep = appState.savedStepFor(widget.question.id)
      .clamp(0, widget.question.steps.length - 1)
      .toInt();

  // Record the question after the screen is built.
  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!mounted) return;

    appState.saveQuestionStep(
      widget.question.id,
      currentStep,
    );
  });
}

  // ------------------------------------------------------------
  // CHECK ANSWER
  // ------------------------------------------------------------

  void checkAnswer(QuestionStep step) {

  if (step.isNumerical) {

    // Convert the student's text into a number.
    final enteredValue =
        double.tryParse(numericalInput.trim());

    // Reject invalid numerical inputs.
    if (enteredValue == null || !enteredValue.isFinite) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid number.'),
        ),
      );
      return;
    }

    setState(() {
      answerChecked = true;

      // Check whether the answer is within tolerance.
      isCorrect =
          (enteredValue - step.numericAnswer!).abs()
              <= step.tolerance;
    });

  } else {

    // Existing MCQ answer checking.
    if (selectedOption == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select an answer first.'),
        ),
      );
      return;
    }

    setState(() {
      answerChecked = true;
      isCorrect = selectedOption == step.correctOption;
    });
  }
}

  // ------------------------------------------------------------
  // MOVE TO NEXT STEP
  // ------------------------------------------------------------

  void goToNextStep() {
  if (currentStep < widget.question.steps.length - 1) {

    setState(() {
      currentStep++;

      selectedOption = null;
      numericalInput = '';
      answerChecked = false;
      isCorrect = false;
    });

    // Save progress to shared appState.
    appState.saveQuestionStep(
      widget.question.id,
      currentStep,
    );

  } else {
    _showCompletionDialog();
  }
}

  // ------------------------------------------------------------
  // COMPLETION POPUP
  // ------------------------------------------------------------

 void _showCompletionDialog() {

  // Record XP before completing the activity.
  final previousXp = appState.xp;

  // Update shared progress data.
 appState.completeGuidedPyp(
  questionId: widget.question.id,
  masteryGroup: widget.question.masteryGroup,
);

  // Calculate how much XP was actually earned.
  final earnedXp = appState.xp - previousXp;

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text('Guided PYP Complete! 🎉'),

        content: Text(
          'You completed ${widget.question.year} '
          'Semester ${widget.question.semester} '
          '${widget.question.questionNumber}.\n\n'
          '+$earnedXp XP earned!\n'
          'Activity completed.',
        ),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(this.context);
            },
            child: const Text('Done'),
          ),
        ],
      );
    },
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // --------------------------------------------------
            // TOP BAR
            // --------------------------------------------------
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back),
                ),

                const SizedBox(width: 4),

                const Expanded(
                  child: Text(
                    'Guided PYP',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Text(
  '${widget.question.year} Semester ${widget.question.semester} · ${widget.question.questionNumber}',
              style: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 20),

            // --------------------------------------------------
            // STEP PROGRESS
            // --------------------------------------------------

            Text(
              'Step ${currentStep + 1} of ${widget.question.steps.length}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            LinearProgressIndicator(
              // currentStep starts at 0.
              //
              // So:
              // Step 1 = 1/3
              // Step 2 = 2/3
              // Step 3 = 3/3
              value: (currentStep + 1) / widget.question.steps.length,
              minHeight: 8,
            ),

            const SizedBox(height: 28),

            // --------------------------------------------------
            // QUESTION CONTENT
            // --------------------------------------------------
            // Display the circuit diagram if one exists.
            if (widget.question.circuitImage != null) ...[
              Card(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Image.asset(
                    widget.question.circuitImage!,
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
            // We show a different question depending
            // on the current step.
            _buildQuestionCard(
              step: widget.question.steps[currentStep],
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // REUSABLE QUESTION CARD
  // ============================================================

  Widget _buildQuestionCard({
  required QuestionStep step,
}) {

  final question = step.question;
  final options = step.options;
  final explanation = step.explanation;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ------------------------------------------------------
        // QUESTION
        // ------------------------------------------------------

        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Text(
              question,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),

        const SizedBox(height: 18),

        // ------------------------------------------------------
        // ANSWER OPTIONS
        // ------------------------------------------------------

        // List.generate lets us create one widget
        // for every answer inside the options list.
        // Display a numerical input box if required.
        if (step.isNumerical)
          TextFormField(
            key: ValueKey(currentStep),

            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
              signed: true,
            ),

            readOnly: answerChecked,

            decoration: InputDecoration(
              labelText: 'Enter your answer',
              suffixText: step.unit,
              border: const OutlineInputBorder(),
            ),

            onChanged: (value) {
              numericalInput = value;
            },
          )
        else
        ...List.generate(
          options.length,
          (index) {
            final bool isSelected = selectedOption == index;

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                onTap: () {
                  // Once the student has checked the answer,
                  // don't let them change it anymore.
                  if (!answerChecked) {
                    setState(() {
                      selectedOption = index;
                    });
                  }
                },

                borderRadius: BorderRadius.circular(12),

                child: Container(
                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),

                    border: Border.all(
                      color: isSelected
                          ? Theme.of(context).colorScheme.primary
                          : Colors.grey.shade300,

                      width: isSelected ? 2 : 1,
                    ),
                  ),

                  child: Row(
                    children: [
                      Icon(
                        isSelected
                            ? Icons.radio_button_checked
                            : Icons.radio_button_off,
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Text(
                          options[index],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),

        const SizedBox(height: 12),

        // ------------------------------------------------------
        // CHECK ANSWER BUTTON
        // ------------------------------------------------------

        if (!answerChecked)
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {
                checkAnswer(step);
              },

              child: const Text('Check Answer'),
            ),
          ),

        // ------------------------------------------------------
        // FEEDBACK
        // ------------------------------------------------------

        if (answerChecked) ...[
          const SizedBox(height: 14),

          Container(
            width: double.infinity,

            padding: const EdgeInsets.all(16),

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),

              color: isCorrect
                  ? Colors.green.shade50
                  : Colors.red.shade50,
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                      isCorrect
                          ? 'Correct!'
                          : 'Not quite.',

                      style: TextStyle(
                        fontWeight: FontWeight.bold,

                        color: isCorrect
                            ? Colors.green.shade800
                            : Colors.red.shade800,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Text(explanation),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // Only allow students to continue
          // once they have chosen the correct answer.
          if (isCorrect)
            SizedBox(
              width: double.infinity,

              child: FilledButton.icon(
                onPressed: goToNextStep,

                icon: Icon(
                  currentStep == widget.question.steps.length - 1
                      ? Icons.check
                      : Icons.arrow_forward,
                ),

                label: Text(
                  currentStep == widget.question.steps.length - 1
                      ? 'Complete Guided PYP'
                      : 'Next Step',
                ),
              ),
            ),

          // If wrong, let them try again.
          if (!isCorrect)
            SizedBox(
              width: double.infinity,

              child: OutlinedButton(
                onPressed: () {
                  setState(() {
                    selectedOption = null;
                    answerChecked = false;
                    isCorrect = false;
                  });
                },

                child: const Text('Try Again'),
              ),
            ),
        ],
      ],
    );
  }
}