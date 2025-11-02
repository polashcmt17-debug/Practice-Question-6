import 'dart:io';

class Question {
  String questionText;
  List<String> options;
  int correctAnswerIndex;

  Question(this.questionText, this.options, this.correctAnswerIndex);

  bool checkAnswer(int userAnswer) {
    return userAnswer == correctAnswerIndex;
  }
}

class Quiz {
  List<Question> questions;
  int score = 0;

  Quiz(this.questions);

  void startQuiz() {
    print("=== Welcome to the Quiz ===\n");

    for (int i = 0; i < questions.length; i++) {
      var q = questions[i];
      print("Q${i + 1}: ${q.questionText}");

      for (int j = 0; j < q.options.length; j++) {
        print("${j + 1}. ${q.options[j]}");
      }

      stdout.write("Enter your answer (1-${q.options.length}): ");
      int? userInput = int.tryParse(stdin.readLineSync() ?? '');

      if (userInput != null && userInput >= 1 && userInput <= q.options.length) {
        if (q.checkAnswer(userInput - 1)) {
          print("Correct!\n");
          score++;
        } else {
          print(" Wrong! Correct answer: ${q.options[q.correctAnswerIndex]}\n");
        }
      } else {
        print("Invalid input. Skipping question.\n");
      }
    }

    print("=== Quiz Finished! ===");
    print("Your final score: $score / ${questions.length}");
  }
}

void main() {
  List<Question> questionList = [
    Question("What is the capital of France?", ["Paris", "London", "Berlin", "Rome"], 0),
    Question("Which planet is known as the Red Planet?", ["Earth", "Mars", "Jupiter", "Venus"], 1),
    Question("What is 5 + 3?", ["5", "8", "10", "15"], 1),
  ];

  Quiz quiz = Quiz(questionList);

  quiz.startQuiz();
}
