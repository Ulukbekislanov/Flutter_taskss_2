class TasksModel {
  final int? id;
  final String todo;
  final bool completed;
  final int userId;

  TasksModel({
    this.id,
    required this.todo,
    required this.completed,
    required this.userId,
  });

  factory TasksModel.fromJson(Map<String, dynamic> json) {
    return TasksModel(
      id: json['id'],
      todo: json['todo'],
      completed: json['completed'],
      userId: json['userId'],
    );
  }
}