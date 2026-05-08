// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/module.dart';

class QuizScreen extends StatefulWidget {
  final LearningModule module;

  const QuizScreen({
    super.key,
    required this.module,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late List<int?> selectedAnswers;
  bool submitted = false;
  int score = 0;

  @override
  void initState() {
    super.initState();
    selectedAnswers = List<int?>.filled(widget.module.quizQuestions.length, null);
  }

  bool get allAnswered {
    return selectedAnswers.every((answer) => answer != null);
  }

  Future<void> saveQuizResult() async {
    final prefs = await SharedPreferences.getInstance();
    final username = prefs.getString('username') ?? 'Student';

    await prefs.setBool('${username}_${widget.module.title}_quiz_done', true);
    await prefs.setInt('${username}_${widget.module.title}_quiz_score', score);
    await prefs.setInt(
      '${username}_${widget.module.title}_quiz_total',
      widget.module.quizQuestions.length,
    );
  }

  Future<void> submitQuiz() async {
    int totalScore = 0;

    for (int i = 0; i < widget.module.quizQuestions.length; i++) {
      if (selectedAnswers[i] == widget.module.quizQuestions[i].answer) {
        totalScore++;
      }
    }

    setState(() {
      score = totalScore;
      submitted = true;
    });

    await saveQuizResult();

    if (!mounted) return;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        title: const Text('Quiz Completed'),
        content: Text(
          'You scored $score/${widget.module.quizQuestions.length}.',
          style: const TextStyle(fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Review Answers'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  Color optionColor({
    required int questionIndex,
    required int optionIndex,
  }) {
    if (!submitted) {
      if (selectedAnswers[questionIndex] == optionIndex) {
        return Colors.green.withOpacity(0.15);
      }
      return Colors.white;
    }

    final correctAnswer = widget.module.quizQuestions[questionIndex].answer;
    final selectedAnswer = selectedAnswers[questionIndex];

    if (optionIndex == correctAnswer) {
      return Colors.green.withOpacity(0.20);
    }

    if (selectedAnswer == optionIndex && selectedAnswer != correctAnswer) {
      return Colors.red.withOpacity(0.18);
    }

    return Colors.white;
  }

  Color optionBorderColor({
    required int questionIndex,
    required int optionIndex,
  }) {
    if (!submitted) {
      if (selectedAnswers[questionIndex] == optionIndex) {
        return Colors.green;
      }
      return Colors.grey.shade300;
    }

    final correctAnswer = widget.module.quizQuestions[questionIndex].answer;
    final selectedAnswer = selectedAnswers[questionIndex];

    if (optionIndex == correctAnswer) {
      return Colors.green;
    }

    if (selectedAnswer == optionIndex && selectedAnswer != correctAnswer) {
      return Colors.red;
    }

    return Colors.grey.shade300;
  }

  IconData? optionIcon({
    required int questionIndex,
    required int optionIndex,
  }) {
    if (!submitted) return null;

    final correctAnswer = widget.module.quizQuestions[questionIndex].answer;
    final selectedAnswer = selectedAnswers[questionIndex];

    if (optionIndex == correctAnswer) {
      return Icons.check_circle;
    }

    if (selectedAnswer == optionIndex && selectedAnswer != correctAnswer) {
      return Icons.cancel;
    }

    return null;
  }

  Color? optionIconColor({
    required int questionIndex,
    required int optionIndex,
  }) {
    if (!submitted) return null;

    final correctAnswer = widget.module.quizQuestions[questionIndex].answer;
    final selectedAnswer = selectedAnswers[questionIndex];

    if (optionIndex == correctAnswer) {
      return Colors.green;
    }

    if (selectedAnswer == optionIndex && selectedAnswer != correctAnswer) {
      return Colors.red;
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final questions = widget.module.quizQuestions;

    return Scaffold(
      backgroundColor: const Color(0xFFE8FFF1),
      appBar: AppBar(
        title: Text('${widget.module.title} Quiz'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: questions.isEmpty
          ? const Center(
              child: Text(
                'No quiz questions available for this module.',
                style: TextStyle(fontSize: 16),
              ),
            )
          : Column(
              children: [
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 24,
                        backgroundColor: Color(0xFFE8FFF1),
                        child: Icon(
                          Icons.quiz,
                          color: Colors.green,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.module.title,
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              submitted
                                  ? 'Score: $score/${questions.length}'
                                  : '${questions.length} questions',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    itemCount: questions.length,
                    itemBuilder: (context, questionIndex) {
                      final question = questions[questionIndex];

                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.07),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Question ${questionIndex + 1}',
                              style: const TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              question.question,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 14),

                            ...List.generate(question.options.length, (optionIndex) {
                              final icon = optionIcon(
                                questionIndex: questionIndex,
                                optionIndex: optionIndex,
                              );

                              return GestureDetector(
                                onTap: submitted
                                    ? null
                                    : () {
                                        setState(() {
                                          selectedAnswers[questionIndex] =
                                              optionIndex;
                                        });
                                      },
                                child: Container(
                                  width: double.infinity,
                                  margin: const EdgeInsets.only(bottom: 10),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 13,
                                  ),
                                  decoration: BoxDecoration(
                                    color: optionColor(
                                      questionIndex: questionIndex,
                                      optionIndex: optionIndex,
                                    ),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: optionBorderColor(
                                        questionIndex: questionIndex,
                                        optionIndex: optionIndex,
                                      ),
                                      width: 1.4,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          question.options[optionIndex],
                                          style: const TextStyle(
                                            fontSize: 15.5,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                      if (icon != null)
                                        Icon(
                                          icon,
                                          color: optionIconColor(
                                            questionIndex: questionIndex,
                                            optionIndex: optionIndex,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                if (!submitted)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            allAnswered ? Colors.green : Colors.grey,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: allAnswered ? submitQuiz : null,
                      child: const Text(
                        'Submit Quiz',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}