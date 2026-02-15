class Task {
  final String id;
  final String title;
  final String description;
  final String category;
  final DateTime date;
  bool isCompleted;
  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.date,
    this.isCompleted = false,
  });
  // Toggle completion status
  void toggleComplete() {
    isCompleted = !isCompleted;
  }
  // Create a copy of the task with updated values
  Task copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    DateTime? date,
    bool? isCompleted,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      date: date ?? this.date,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}