import 'package:flutter/material.dart';

/// ------------------------------------------------------------
/// APP STATE
/// ------------------------------------------------------------
///
/// This class stores information that needs to be shared
/// between MULTIPLE screens.
///
/// Example:
///
/// Guided PYP completes
///        ↓
/// q1Mastery changes
///        ↓
/// Progress screen automatically updates
///
/// We use ChangeNotifier because it can tell Flutter:
/// "My data changed — rebuild anything listening to me."
class AppState extends ChangeNotifier {
  // ------------------------------------------------------------
  // CURRENT USER PROGRESS
  // ------------------------------------------------------------

// Mastery is based on the student's best checkpoint score.
double get q1Mastery { return bestCheckpointScore('q1_checkpoint'); }
double get q2Mastery { return bestCheckpointScore('q2_checkpoint'); }
double get q3Mastery { return bestCheckpointScore('q3_checkpoint'); }

  int xp = 120;
  int streak = 5;

  bool dailyGoalCompleted = false;

 // Stores the IDs of all completed guided PYPs.
final Set<String> completedQuestionIds = {};
// Stores the IDs of completed theory lessons.
final Set<String> completedLessonIds = {};
// ------------------------------------------------------------
// CHECKPOINT TRACKING
// ------------------------------------------------------------

// Store the highest score achieved for each checkpoint.
final Map<String, double> _checkpointBestScores = {};

// Store the IDs of passed checkpoints.
final Set<String> _passedCheckpointIds = {};

// Retrieve the student's best score.
double bestCheckpointScore(String checkpointId) {
  return _checkpointBestScores[checkpointId] ?? 0.0;
}
// Check whether the student has attempted a checkpoint.
bool hasAttemptedCheckpoint(String checkpointId) {
  return _checkpointBestScores.containsKey(checkpointId);
}
// Return a readable mastery status.
String masteryLabelFor(String checkpointId) {
  if (!hasAttemptedCheckpoint(checkpointId)) {
    return 'Not yet assessed';
  }

  final score = bestCheckpointScore(checkpointId);

  return '${(score * 100).round()}%';
}

// Check whether a checkpoint has been passed.
bool isCheckpointPassed(String checkpointId) {
  return _passedCheckpointIds.contains(checkpointId);
}

// Record the result of a checkpoint attempt.
int recordCheckpointResult({
  required String checkpointId,
  required double score,
  required double passingScore,
  required int xpReward,
}) {
  final previousBest = bestCheckpointScore(checkpointId);

  // Only replace the best score if the student improves.
  if (!hasAttemptedCheckpoint(checkpointId) ||
    score > previousBest) {
  _checkpointBestScores[checkpointId] = score;
}


  int earnedXp = 0;

  // Reward XP only for the first successful attempt.
  if (score >= passingScore &&
      !isCheckpointPassed(checkpointId)) {

    _passedCheckpointIds.add(checkpointId);

    xp += xpReward;
    earnedXp = xpReward;
  }

  // A submitted assessment counts as today's learning activity.
  dailyGoalCompleted = true;

  notifyListeners();

  return earnedXp;
}

// Check whether a particular lesson is completed.
bool isLessonCompleted(String lessonId) {
  return completedLessonIds.contains(lessonId);
}
// Calculate the proportion of completed theory lessons.
double learningProgressFor(List<String> lessonIds) {

  if (lessonIds.isEmpty) {
    return 0.0;
  }

  final completedCount = lessonIds.where((id) {
    return isLessonCompleted(id);
  }).length;

  return completedCount / lessonIds.length;
}
// Q1 theory learning progress
double get q1LearningProgress {
  return learningProgressFor([
    'q1_op_amp_basics',
    'q1_amplifier_configurations',
  ]);
}

// Q2 theory learning progress
double get q2LearningProgress {
  return learningProgressFor([
    'q2_energy_storage_basics',
    'q2_initial_final_conditions',
    'q2_time_constant',
  ]);
}

// Record theory lesson completion.
void completeLesson(String lessonId) {

  // Prevent the same lesson from awarding XP twice.
  if (isLessonCompleted(lessonId)) {
    return;
  }

  completedLessonIds.add(lessonId);

  // Reward the student.
  xp += 10;

  // Complete today's learning goal.
  dailyGoalCompleted = true;

  // Update all listening screens.
  notifyListeners();
}

// Stores the current step of unfinished questions.
final Map<String, int> _inProgressSteps = {};

// Retrieve the most recently accessed unfinished question.
String? get resumeQuestionId {
  if (_inProgressSteps.isEmpty) {
    return null;
  }

  return _inProgressSteps.keys.last;
}

// Retrieve the saved step for a question.
int savedStepFor(String questionId) {
  return _inProgressSteps[questionId] ?? 0;
}

// Save the student's current progress.
void saveQuestionStep(String questionId, int step) {
  if (isQuestionCompleted(questionId)) {
    return;
  }

  _inProgressSteps.remove(questionId);
  _inProgressSteps[questionId] = step;

  notifyListeners();
}

// Check whether a particular question has been completed.
bool isQuestionCompleted(String questionId) {
  return completedQuestionIds.contains(questionId);
}

// Maintains compatibility with the existing Progress screen.
bool get guidedPypCompleted {
  return isQuestionCompleted('2526_s2_q1a');
}

// ------------------------------------------------------------
// COMPLETE GUIDED PYP
// ------------------------------------------------------------

void completeGuidedPyp({
  required String questionId,
  required int masteryGroup,
}) {

  // Prevent invalid mastery groups.
  if (masteryGroup < 1 || masteryGroup > 3) {
    return;
  }

  // Prevent the same question from awarding XP twice.
  if (isQuestionCompleted(questionId)) {
    return;
  }

  // Record the completed question.
  completedQuestionIds.add(questionId);
  _inProgressSteps.remove(questionId);


  // Reward the student.
  xp += 20;

  // Complete today's learning goal.
  dailyGoalCompleted = true;

  // Notify all screens listening to appState.
  notifyListeners();
}
}

/// ------------------------------------------------------------
/// GLOBAL APP STATE
/// ------------------------------------------------------------
///
/// We create ONE AppState object that the whole app can use.
///
/// This is okay for our MVP.
/// Later, we may replace this with a more scalable state
/// management solution and database persistence.
final appState = AppState();