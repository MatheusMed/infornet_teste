import 'package:infornert_teste/app_todo/core/utils/records_either.dart';
import 'package:infornert_teste/app_todo/data/datasource/i_get_all_todo_datasource.dart';
import 'package:infornert_teste/app_todo/domain/entities/todo_entity.dart';
import 'package:infornert_teste/app_todo/domain/repositories/i_get_all_todo_repository.dart';

class GetAllTodosRepositoryImp implements IGetAllNotesRepository {
  final IGetAllTodoDatasource _getAllTodoDatasource;
  GetAllTodosRepositoryImp(this._getAllTodoDatasource);
  @override
  Future<Result<List<TodoEntity>>> call() async {
    return await _getAllTodoDatasource();
  }
}
