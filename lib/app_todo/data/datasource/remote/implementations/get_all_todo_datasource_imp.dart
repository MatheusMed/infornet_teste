import 'package:infornert_teste/app_todo/core/services/http_services/i_http_services.dart';
import 'package:infornert_teste/app_todo/core/utils/error/error_exception.dart';
import 'package:infornert_teste/app_todo/core/utils/records_either.dart';
import 'package:infornert_teste/app_todo/data/datasource/i_get_all_todo_datasource.dart';
import 'package:infornert_teste/app_todo/data/dto/todo_entity_dto.dart';
import 'package:infornert_teste/app_todo/domain/entities/todo_entity.dart';

class GetAllTodoDatasourceImp implements IGetAllTodoDatasource {
  final IHttpServices _httpServices;

  GetAllTodoDatasourceImp(this._httpServices);
  @override
  Future<Result<List<TodoEntity>>> call() async {
    try {
      final response = await _httpServices.get(
        url: "http://lf.infornet.com.br:3010/todos",
      );

      final listaConvert = (response.data as List).map((e) {
        return TodoEntityDto.fromMap(e);
      }).toList();

      return Success(listaConvert);
    } on ErrorException catch (e) {
      return Failure(ErrorException("Erro no datasource ${e.message}"));
    }
  }
}
