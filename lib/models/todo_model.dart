/// Model ini mewakili skema database To-Do List dari backend.
class TodoModel {
  final int id;
  final String title;
  final String? description;
  final bool isCompleted;
  final DateTime? createdAt;

  TodoModel({
    required this.id,
    required this.title,
    this.description,
    this.isCompleted = false,
    this.createdAt,
  });

  factory TodoModel.fromJson(Map<String, dynamic> json) {
    return TodoModel(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String?,
      // Backend mungkin mengirim 1/0 atau true/false untuk is_completed
      isCompleted: json['is_completed'] == 1 || json['is_completed'] == true,
      createdAt: json['created_at'] != null ? DateTime.tryParse(json['created_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'is_completed': isCompleted,
      'created_at': createdAt?.toIso8601String(),
    };
  }
}
