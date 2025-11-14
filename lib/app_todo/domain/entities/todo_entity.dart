class TodoEntity {
  final String id;
  final String userId;
  final String title;
  final bool completed;
  const TodoEntity({
    required this.id,
    required this.userId,
    required this.title,
    required this.completed,
  });
}
