class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  factory QuizQuestion.fromMap(Map<String, dynamic> map) {
    return QuizQuestion(
      question: map['question'] as String,
      options: List<String>.from(map['options'] as List),
      correctIndex: map['correctIndex'] as int,
      explanation: map['explanation'] as String,
    );
  }
}

class CodeExample {
  final String title;
  final String code;
  final String output;

  const CodeExample({
    required this.title,
    required this.code,
    required this.output,
  });

  factory CodeExample.fromMap(Map<String, dynamic> map) {
    return CodeExample(
      title: map['title'] as String,
      code: map['code'] as String,
      output: map['output'] as String,
    );
  }
}

class LessonModel {
  final int id;
  final String stage;
  final String title;
  final String explanation;
  final String examWarning;
  final List<CodeExample> examples;
  final List<QuizQuestion> quiz;

  const LessonModel({
    required this.id,
    required this.stage,
    required this.title,
    required this.explanation,
    required this.examWarning,
    required this.examples,
    required this.quiz,
  });

  factory LessonModel.fromMap(Map<String, dynamic> map) {
    return LessonModel(
      id: map['id'] as int,
      stage: map['stage'] as String,
      title: map['title'] as String,
      explanation: map['explanation'] as String,
      examWarning: map['examWarning'] as String,
      examples: (map['examples'] as List)
          .map((e) => CodeExample.fromMap(Map<String, dynamic>.from(e)))
          .toList(),
      quiz: (map['quiz'] as List)
          .map((e) => QuizQuestion.fromMap(Map<String, dynamic>.from(e)))
          .toList(),
    );
  }
}
