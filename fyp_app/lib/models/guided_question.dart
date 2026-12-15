// Represents one step inside a guided PYP question.

class QuestionStep {
  final String question;
  final List<String> options;
  final int? correctOption;
  final String explanation;

  // Numerical answer properties
  final double? numericAnswer;
  final double tolerance;
  final String unit;

  // Constructor for MCQ questions
  const QuestionStep({
    required this.question,
    required this.options,
    required this.correctOption,
    required this.explanation,
  })  : numericAnswer = null,
        tolerance = 0,
        unit = '';

  // Constructor for numerical questions
  const QuestionStep.numerical({
    required this.question,
    required this.numericAnswer,
    required this.explanation,
    this.tolerance = 0.01,
    this.unit = '',
  })  : options = const [],
        correctOption = null;

  // Identify whether this is a numerical question.
  bool get isNumerical => numericAnswer != null;
}

// Represents one complete guided PYP activity.

class GuidedQuestion {

  final String id;
  final String year;
  final int semester;
  final String questionNumber;
  final String topic;
  final int masteryGroup;
  final String? circuitImage;

  final List<QuestionStep> steps;

  const GuidedQuestion({
    required this.id,
    required this.year,
    required this.semester,
    required this.questionNumber,
    required this.topic,
    required this.masteryGroup,
    this.circuitImage,
    required this.steps,
  });
}