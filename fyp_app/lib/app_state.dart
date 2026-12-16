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

  double q1Mastery = 0.50;
  double q2Mastery = 0.25;
  double q3Mastery = 0.00;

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
  if (score > previousBest) {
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

  // Update the relevant mastery group.
  switch (masteryGroup) {
    case 1:
      q1Mastery = (q1Mastery + 0.10)
          .clamp(0.0, 1.0).toDouble();
      break;

    case 2:
      q2Mastery = (q2Mastery + 0.10)
          .clamp(0.0, 1.0).toDouble();
      break;

    case 3:
      q3Mastery = (q3Mastery + 0.10)
          .clamp(0.0, 1.0).toDouble();
      break;
  }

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