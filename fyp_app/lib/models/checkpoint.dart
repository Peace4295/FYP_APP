import 'package:fyp_app/models/guided_question.dart';

// Represents one checkpoint assessment.
class Checkpoint {
  final String id;
  final String title;
  final String description;
  final int masteryGroup;

  final List<QuestionStep> questions;

  final double passingScore;
  final int xpReward;

  const Checkpoint({
    required this.id,
    required this.title,
    required this.description,
    required this.masteryGroup,
    required this.questions,
    this.passingScore = 0.80,
    this.xpReward = 30,
  });
}