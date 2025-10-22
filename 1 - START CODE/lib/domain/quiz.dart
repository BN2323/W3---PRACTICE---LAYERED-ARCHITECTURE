import 'package:uuid/uuid.dart';

final _uuid = Uuid();

class Question {
  final String id;
  final String title;
  final List<String> choices;
  final String goodChoice;
  final int points;
  Question(
      {String? id,
      required this.title,
      required this.choices,
      required this.goodChoice,
      this.points = 1})
      : id = id ?? _uuid.v4();
}

class Answer {
  final String id;
  final String questionId;
  final Question question;
  final String answerChoice;

  Answer({String? id, required this.questionId, required this.question, required this.answerChoice})
      : id = id ?? _uuid.v4();

  bool isGood() {
    return this.answerChoice == question.goodChoice;
  }
}

class Quiz {
  final String id;
  final List<Question> questions;
  final List<Player> players = [];
  Quiz({String? id, required this.questions}) : id = id ?? _uuid.v4();

  Player createPlayer(String name) {
    Player player = Player(name);
    players.add(player);
    return player;
  }

  Question getQuestionById(String id) {
  return questions.firstWhere(
    (q) => q.id == id,
    orElse: () => Question(
      id: id,
      title: 'Unknown question',
      choices: [],
      goodChoice: '',
      points: 0,
    ),
  );
}

}

class Player {
  final String id;
  final String name;
  final List<Answer> answers = [];

  Player(this.name, {String? id}) : id = id ?? _uuid.v4();

  void addAnswer(Answer asnwer) {
    this.answers.add(asnwer);
  }

  int getScoreInPercentage(int questionLength) {
    int totalSCore = 0;
    for (Answer answer in answers) {
      if (answer.isGood()) {
        totalSCore++;
      }
    }
    return ((totalSCore / questionLength) * 100).toInt();
  }

  int getScoreInPoint() {
    return answers.fold(0, (sum, a) {
      if (a.isGood()) {
        return sum + a.question.points;
      }

      return sum;
    });
  }

  Answer getAnswerById(String id) {
    return answers.firstWhere((a) => a.id == id);
  }
}
