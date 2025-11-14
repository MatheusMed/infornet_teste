import 'package:infornert_teste/app_todo/core/utils/records_either.dart';
import 'package:infornert_teste/app_todo/domain/entities/todo_entity.dart';

abstract interface class IGetAllNotesRepository {
  Future<Result<List<TodoEntity>>> call();
}
