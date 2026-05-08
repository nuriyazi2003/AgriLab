class QuizQuestion {
  final String question;
  final List<String> options;
  final int answer;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.answer,
  });
}

class LearningModule {
  final String title;
  final String description;
  final String content;

  // General programming example first
  final String example;

  // Agriculture example second
  final String agricultureExample;

  // Quiz belongs to each module
  final List<QuizQuestion> quizQuestions;

  const LearningModule({
    required this.title,
    required this.description,
    required this.content,
    required this.example,
    required this.agricultureExample,
    required this.quizQuestions,
  });
}