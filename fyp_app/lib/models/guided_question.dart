// Represents one step inside a guided PYP question.

class QuestionStep {

  final String question;
  final List<String> options;
  final int correctOption;
  final String explanation;

  const QuestionStep({
    required this.question,
    required this.options,
    required this.correctOption,
    required this.explanation,
  });
}