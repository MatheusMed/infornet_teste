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
  RxBool isLoading = false.obs;

  Future<Result<List<TodoEntity>>> getAllTodo() async {
    final response = await _getAllTodoDatasource();

    isLoading.value = true;

    if (response is Success<List<TodoEntity>>) {
      listaTodo.value = response.data;

      await _storageService.writeList<TodoEntity>(
        "listaTodo",
        response.data,
        toMap: (todo) => todo.toMap(),
      );

      isLoading.value = false;
    } else if (response is Failure<ErrorException>) {
      listaTodo.value = [];

      isLoading.value = false;
    }

    return response;
  }

  Future<List<TodoEntity>> getAllTodoOffline() async {
    final todos = await _storageService.readList<TodoEntity>(
      "listaTodo",
      fromMap: (map) => TodoEntityDto.fromMap(map),
    );

    listaTodo.value = todos;

    return todos;
  }

  // Você também pode usar o lifecycle do GetX (onInit) para escutar
  // automaticamente as mudanças de conexão.
  //
  // @override
  // void onInit() {
  //   super.onInit();
  //
  //   InternetConnectionService().listenInternetStatus().listen((hasInternet) async {
  //     if (hasInternet) {
  //       await getAllTodo();
  //     } else {
  //       await getAllTodoOffline();
  //     }
  //   });
  // }
}
