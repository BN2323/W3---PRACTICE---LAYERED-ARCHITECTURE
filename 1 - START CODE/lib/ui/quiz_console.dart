import 'dart:io';

import '../domain/quiz.dart';

class QuizConsole {
  Quiz quiz;

  QuizConsole({required this.quiz});

  void startQuiz() {
    print('--- Welcome to the Quiz ---\n');

    while (true) {
      stdout.write('Your name: ');
      String? playerName = stdin.readLineSync();
      Player? player;
      if (playerName != null && playerName.isNotEmpty) {
        bool isExisted = quiz.players.any((e) {
          if (e.name == playerName) {
            player = e;
          }
          return e.name == playerName;
        });

        if (!isExisted)
          player = quiz.createPlayer(playerName);
        else
          player?.answers.clear();
      } else {
        print('--- Quiz Finished ---');
        return;
      }
      for (var question in quiz.questions) {
        print('Question: ${question.title} - ( ${question.points} points )');
        print('Choices: ${question.choices}');
        stdout.write('Your answer: ');
        String? userInput = stdin.readLineSync();

        // Check for null input
        if (userInput != null && userInput.isNotEmpty) {
          Answer answer = Answer(questionId: question.id, question: question, answerChoice: userInput);
          player!.addAnswer(answer);
        } else {
          print('No answer entered. Skipping question.');
        }

        print('');
      }

      int percentages = player!.getScoreInPercentage(quiz.questions.length);
      int points = player!.getScoreInPoint();
      print('$playerName, Your score in percentages: $percentages % correct');
      print('$playerName, Your score in points: $points points correct');

      quiz.players.forEach(
          (e) => print('Player: ${e.name}\t\tScore: ${e.getScoreInPoint()}'));
    }
  }
}
