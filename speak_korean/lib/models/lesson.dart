class Lesson {
  final String id;
  final String title;
  final String description;
  final String category;
  final int level;
  final List<LessonContent> contents;
  final bool isCompleted;
  final int points;
  
  Lesson({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.level,
    required this.contents,
    this.isCompleted = false,
    this.points = 10,
  });
  
  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      category: json['category'],
      level: json['level'],
      contents: (json['contents'] as List)
          .map((content) => LessonContent.fromJson(content))
          .toList(),
      isCompleted: json['isCompleted'] ?? false,
      points: json['points'] ?? 10,
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'level': level,
      'contents': contents.map((content) => content.toJson()).toList(),
      'isCompleted': isCompleted,
      'points': points,
    };
  }
}

class LessonContent {
  final String id;
  final String type; // 'vocabulary', 'dialogue', 'grammar', 'practice'
  final String koreanText;
  final String translation;
  final String? audioUrl;
  final String? imageUrl;
  final List<String>? options; // 연습 문제용
  final String? correctAnswer;
  final String? explanation;
  
  LessonContent({
    required this.id,
    required this.type,
    required this.koreanText,
    required this.translation,
    this.audioUrl,
    this.imageUrl,
    this.options,
    this.correctAnswer,
    this.explanation,
  });
  
  factory LessonContent.fromJson(Map<String, dynamic> json) {
    return LessonContent(
      id: json['id'],
      type: json['type'],
      koreanText: json['koreanText'],
      translation: json['translation'],
      audioUrl: json['audioUrl'],
      imageUrl: json['imageUrl'],
      options: json['options'] != null 
          ? List<String>.from(json['options'])
          : null,
      correctAnswer: json['correctAnswer'],
      explanation: json['explanation'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'koreanText': koreanText,
      'translation': translation,
      'audioUrl': audioUrl,
      'imageUrl': imageUrl,
      'options': options,
      'correctAnswer': correctAnswer,
      'explanation': explanation,
    };
  }
}
