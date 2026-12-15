// Represents one section within a theory lesson.
class LessonSection {
  final String heading;
  final String content;

  // Optional formula and diagram.
  final String? formula;
  final String? imagePath;

  const LessonSection({
    required this.heading,
    required this.content,
    this.formula,
    this.imagePath,
  });
}

// Represents one complete theory lesson.
class TheoryLesson {
  final String id;
  final String title;
  final String description;
  final int masteryGroup;

  final List<LessonSection> sections;

  const TheoryLesson({
    required this.id,
    required this.title,
    required this.description,
    required this.masteryGroup,
    required this.sections,
  });
}