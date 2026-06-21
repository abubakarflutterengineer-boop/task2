class TaskModel {
  final String id;
  final String title;
  final String description;

  final bool isDone;
  final bool isFavorite;

  final DateTime createdAt;
  final DateTime? dueDate;

  final String priority; // low, medium, high

  TaskModel({
    required this.id,
    required this.title,
    this.description = '',
    this.isDone = false,
    this.isFavorite = false,
    required this.createdAt,
    this.dueDate,
    this.priority = 'low',
  });
  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',

      isDone: json['isDone'] ?? false,
      isFavorite: json['isFavorite'] ?? false,

      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),

      dueDate: json['dueDate'] != null ? DateTime.parse(json['dueDate']) : null,

      priority: json['priority'] ?? 'low',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "description": description,

      "isDone": isDone,
      "isFavorite": isFavorite,

      "createdAt": createdAt.toIso8601String(),
      "dueDate": dueDate?.toIso8601String(),

      "priority": priority,
    };
  }

  TaskModel copyWith({
    String? id,
    String? title,
    String? description,
    bool? isDone,
    bool? isFavorite,
    DateTime? createdAt,
    DateTime? dueDate,
    String? priority,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isDone: isDone ?? this.isDone,
      isFavorite: isFavorite ?? this.isFavorite,
      createdAt: createdAt ?? this.createdAt,
      dueDate: dueDate ?? this.dueDate,
      priority: priority ?? this.priority,
    );
  }
}
