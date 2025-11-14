import 'package:infornert_teste/app_todo/core/services/http_services/i_http_services.dart';
import 'package:infornert_teste/app_todo/core/services/storage_service/i_storage_service.dart';
import 'package:infornert_teste/app_todo/core/utils/error/error_exception.dart';
import 'package:infornert_teste/app_todo/core/utils/records_either.dart';
import 'package:infornert_teste/app_todo/data/datasource/i_login_datasource.dart';

class LoginDatasourceImp implements ILoginDatasource {
  final IHttpServices _httpServices;
  final IStorageService _iStorageService;
  LoginDatasourceImp(this._httpServices, this._iStorageService);
  @override
  Future<Result<String>> login({
    required String user,
    required String senha,
  }) async {
    try {
      final response = await _httpServices.post(
        url: "http://lf.infornet.com.br:3010/auth",
        headers: {"x-login": user, "x-senha": senha},
        body: null,
      );
      await _iStorageService.write<String>("token", response.data["token"]);
      return Success(response.data["token"]);
    } on ErrorException catch (e) {
      return Failure(ErrorException("Erro no datasource ${e.toString()}"));
    }
  }
}
