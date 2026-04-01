class Note {
  final int userId;
  final int id;
  final String title;
  final bool completed;

  Note({
    required this.userId,
    required this.id,
    required this.title,
    required this.completed,
  });

  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      userId: json['userId'],
      id: json['id'],
      title: json['title'],
      completed: json['completed'],
    );
  }
}