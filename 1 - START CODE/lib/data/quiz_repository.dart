import 'dart:convert';
import 'dart:io';
import '../domain/quiz.dart';

class QuizRepository {
  final String filePath;

  QuizRepository(this.filePath);

  Quiz readQuiz() {
    final file = File(filePath);
    final content = file.readAsStringSync();
    final data = jsonDecode(content);

    var questionJson = data['questions'] as List<dynamic>? ?? [];
    var questions = questionJson.map((q) {
      return Question(
          title: q['title'],
          choices: List<String>.from(q['choices']),
          goodChoice: q['goodChoice'],
          points: q['points']);
    }).toList();

    var quiz = Quiz(id: data['id'], questions: questions);

    // Read players + their answers
    if (data['players'] != null) {
      var playersJson = data['players'] as List<dynamic>? ?? [];
      for (var p in playersJson) {
        var player = Player(p['name'], id: p['id']);
        var answersJson = p['answers'] as List<dynamic>? ?? [];

        for (var a in answersJson) {
          var questionId = a['questionId'];
          var question = quiz.getQuestionById(questionId);
          var answer = Answer(
            id: a['id'],
            questionId: questionId,
            answerChoice: a['answerChoice'],
            question: question,
          );
          player.addAnswer(answer);
        }

        quiz.players.add(player);
      }
    }

    return quiz;
  }

  void writeQuiz(Quiz quiz) {
    final data = {
      'id': quiz.id,
      'questions': quiz.questions.map((q) => {
            'id': q.id,
            'title': q.title,
            'choices': q.choices,
            'goodChoice': q.goodChoice,
            'points': q.points,
          }).toList(),
      'players': quiz.players.map((p) => {
            'id': p.id,
            'name': p.name,
            'answers': p.answers.map((a) => {
                  'id': a.id,
                  'questionId': a.questionId,
                  'answerChoice': a.answerChoice,
                }).toList(),
          }).toList(),
    };

    final file = File(filePath);
    file.writeAsStringSync(const JsonEncoder.withIndent('  ').convert(data));
  }
}
