import 'package:get/state_manager.dart';
import 'package:infornert_teste/app_todo/core/services/storage_service/i_storage_service.dart';
import 'package:infornert_teste/app_todo/core/utils/error/error_exception.dart';
import 'package:infornert_teste/app_todo/core/utils/records_either.dart';
import 'package:infornert_teste/app_todo/data/datasource/i_get_all_todo_datasource.dart';
import 'package:infornert_teste/app_todo/data/dto/todo_entity_dto.dart';
import 'package:infornert_teste/app_todo/domain/entities/todo_entity.dart';

class ListaController extends GetxController {
  final IGetAllTodoDatasource _getAllTodoDatasource;
  final IStorageService _storageService;

  ListaController(this._getAllTodoDatasource, this._storageService);

  RxList<TodoEntity> listaTodo = <TodoEntity>[].obs;

  Future<Result<List<TodoEntity>>> getAllTodo() async {
    final response = await _getAllTodoDatasource();

    if (response is Success<List<TodoEntity>>) {
      listaTodo.value = response.data;

      await _storageService.writeList<TodoEntity>(
        "listaTodo",
        response.data,
        toMap: (todo) => todo.toMap(),
      );

      print(listaTodo);

      // final todos = await _storageService.readList<TodoEntity>(
      //   "listaTodo",
      //   fromMap: (map) => TodoEntityDto.fromMap(map),
      // );
    } else if (response is Failure<ErrorException>) {
      listaTodo.value = [];
    }
    return response;
  }
}
