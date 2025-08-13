// lib/models/note.dart

class Note {
  int? id;
  String title;
  String content;
  DateTime creationDate;

  Note({
    this.id,
    required this.title,
    required this.content,
    required this.creationDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'creationDate': creationDate.toIso8601String(),
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'] as int,
      title: map['title'] as String,
      content: map['content'] as String,
      creationDate: DateTime.parse(map['creationDate'] as String),
    );
  }
}