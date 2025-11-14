import 'package:infornert_teste/app_todo/core/services/http_services/i_http_services.dart';
import 'package:infornert_teste/app_todo/core/utils/error/error_exception.dart';
import 'package:infornert_teste/app_todo/core/utils/records_either.dart';
import 'package:infornert_teste/app_todo/data/datasource/i_login_datasource.dart';

class LoginTodoDatasourceImp implements ILoginDatasource {
  final IHttpServices _httpServices;
  LoginTodoDatasourceImp(this._httpServices);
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
      return Success(response.data["token"]);
    } on ErrorException catch (e) {
      return Failure(ErrorException("Erro no datasource ${e.toString()}"));
    }
  }
}
