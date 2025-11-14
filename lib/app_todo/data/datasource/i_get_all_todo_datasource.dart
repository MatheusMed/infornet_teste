import 'package:infornet_teste/app_todo/core/utils/records_either.dart';
import 'package:infornet_teste/app_todo/domain/entities/todo_entity.dart';

abstract interface class IGetAllTodoDatasource {
  Future<Result<List<TodoEntity>>> call();
}
