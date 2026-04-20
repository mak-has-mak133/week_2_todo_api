class TaskModel {
  final int? id;      // nullable because it's assigned by SQLite on insert
  final String title;
  final bool isDone;

  TaskModel({
    this.id,
    required this.title,
    this.isDone = false,
  });

  // Convert a TaskModel into a Map for SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'isDone': isDone ? 1 : 0,
    };
  }

  // Create a TaskModel from a Map coming out of SQLite
  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      id: map['id'],
      title: map['title'],
      isDone: map['isDone'] == 1,
    );
  }
}