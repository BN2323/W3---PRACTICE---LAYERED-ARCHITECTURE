import 'package:test/test.dart';
import 'package:uuid/uuid.dart';
import '../lib/domain/quiz.dart';

void main() {
  group('Quiz System Tests', () {
    late Question q1, q2, q3;
    late Quiz quiz;

    setUp(() {
      q1 = Question(
          id: Uuid().v4(),
          title: "Capital of France?",
          choices: ["Paris", "London", "Rome"],
          goodChoice: "Paris",
          points: 10);

      q2 = Question(
          id: Uuid().v4(),
          title: "2 + 2 = ?",
          choices: ["2", "4", "5"],
          goodChoice: "4",
          points: 50);

      q3 = Question(
          id: Uuid().v4(),
          title: "Capital of Germany?",
          choices: ["Berlin", "Munich", "Hamburg"],
          goodChoice: "Berlin",
          points: 20);

      quiz = Quiz(id: Uuid().v4(), questions: [q1, q2, q3]);
    });

    test('Single player gets correct score', () {
      var player = quiz.createPlayer("Ben");

      // Answer all questions correctly
      player.addAnswer(Answer(
          id: Uuid().v4(), questionId: q1.id, answerChoice: "Paris", question: q1));
      player.addAnswer(Answer(
          id: Uuid().v4(), questionId: q2.id, answerChoice: "4", question: q2));
      player.addAnswer(Answer(
          id: Uuid().v4(), questionId: q3.id, answerChoice: "Berlin", question: q3));

      expect(player.getScoreInPercentage(quiz.questions.length), equals(100));
      expect(player.getScoreInPoint(), equals(10 + 50 + 20));
    });

    test('Single player partial score', () {
      var player = quiz.createPlayer("Alice");

      // Answer some questions correctly
      player.addAnswer(Answer(
          id: Uuid().v4(), questionId: q1.id, answerChoice: "Paris", question: q1));
      player.addAnswer(Answer(
          id: Uuid().v4(), questionId: q2.id, answerChoice: "5", question: q2));
      player.addAnswer(Answer(
          id: Uuid().v4(), questionId: q3.id, answerChoice: "Berlin", question: q3));

      expect(player.getScoreInPercentage(quiz.questions.length), equals(66));
      expect(player.getScoreInPoint(), equals(10 + 0 + 20));
    });

    test('Multiple players overwrite score', () {
      var player1 = quiz.createPlayer("John");
      var player2 = quiz.createPlayer("Emma");

      // First round answers
      player1.addAnswer(Answer(
          id: Uuid().v4(), questionId: q1.id, answerChoice: "Paris", question: q1));
      player2.addAnswer(Answer(
          id: Uuid().v4(), questionId: q2.id, answerChoice: "4", question: q2));

      expect(player1.getScoreInPoint(), equals(10));
      expect(player2.getScoreInPoint(), equals(50));

      // Overwrite: player1 answers again
      player1.answers.clear();
      player1.addAnswer(Answer(
          id: Uuid().v4(), questionId: q1.id, answerChoice: "London", question: q1));
      player1.addAnswer(Answer(
          id: Uuid().v4(), questionId: q2.id, answerChoice: "4", question: q2));

      expect(player1.getScoreInPoint(), equals(50));
    });

    test('Retrieve question by ID', () {
      var fetched = quiz.getQuestionById(q1.id);
      expect(fetched.title, equals("Capital of France?"));
    });

    test('Retrieve answer by ID', () {
      var player = quiz.createPlayer("Tom");
      var ans = Answer(
          id: Uuid().v4(), questionId: q2.id, answerChoice: "4", question: q2);
      player.addAnswer(ans);

      var fetched = player.getAnswerById(ans.id);
      expect(fetched.answerChoice, equals("4"));
    });
  });
}
