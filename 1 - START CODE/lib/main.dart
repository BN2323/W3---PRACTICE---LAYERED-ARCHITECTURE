import 'dart:io';

import 'package:my_first_project/data/quiz_repository.dart';

import 'domain/quiz.dart';
import 'ui/quiz_console.dart';

void main() {
  final repo = QuizRepository('quiz1.json');

  Quiz quiz;

  if (File('quiz1.json').existsSync()) {
    print("Yes");
    quiz = repo.readQuiz();
  } else {
    quiz = Quiz(questions: [
      Question(
          title: "Capital of France?",
          choices: ["Paris", "London", "Rome"],
          goodChoice: "Paris",
          points: 20),
      Question(
          title: "2 + 2 = ?",
          choices: ["2", "4", "5"],
          goodChoice: "4",
          points: 15),
    ]);
  }

  QuizConsole console = QuizConsole(quiz: quiz);

  console.startQuiz();

  repo.writeQuiz(quiz);
}
