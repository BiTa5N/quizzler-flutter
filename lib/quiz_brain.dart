import 'question.dart';

class QuizBrain {
  int _questionNumber = 0;
  final List<Question> _questionBank = [
    Question(
      questionText: '.آسمون قرمزه',
      questionAnswer: false,
    ),
    Question(
      questionText: '.تابستون گرمه',
      questionAnswer: true,
    ),
    Question(questionText: '.ابر سفیده', questionAnswer: true),
  ];

  void nextQuestion() {
    if (_questionNumber < _questionBank.length - 1) {
      _questionNumber++;
    }
  }

  String getQuestionText() {
    return _questionBank[_questionNumber].questionText;
  }

  bool getCorrectAnswer() {
    return _questionBank[_questionNumber].questionAnswer;
  }

  bool isFinished() {
    if (_questionNumber >= _questionBank.length - 1) {
      return true;
    } else {
      return false;
    }
  }
  void reset(){
    _questionNumber = 0;
  }
}
