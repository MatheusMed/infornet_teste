import 'package:infornert_teste/app_todo/core/utils/records_either.dart';
import 'package:infornert_teste/app_todo/domain/entities/todo_entity.dart';
import 'package:infornert_teste/app_todo/domain/repositories/i_get_all_todo_repository.dart';
import 'package:infornert_teste/app_todo/domain/usecases/i_get_all_todo_usecases.dart';

class GetAllTodoUsecasesImp implements IGetAllNotesUsecases {
  final IGetAllNotesRepository _getAllNotesRepository;
  GetAllTodoUsecasesImp(this._getAllNotesRepository);
  @override
  Future<Result<List<TodoEntity>>> call() async {
    return await _getAllNotesRepository();
  }
}
