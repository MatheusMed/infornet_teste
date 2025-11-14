import 'package:infornert_teste/app_todo/domain/entities/todo_entity.dart';

extension TodoEntityDto on TodoEntity {
  static TodoEntity fromMap(Map json) {
    return TodoEntity(
      id: json["id"],
      title: json["title"],
      completed: json["completed"],
      userId: json["userId"],
    );
  }

  Map<String, dynamic> toMap() {
    return {"id": id, "userId": userId, "title": title, "completed": completed};
  }
}
