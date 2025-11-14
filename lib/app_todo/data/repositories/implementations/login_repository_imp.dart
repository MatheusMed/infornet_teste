import 'package:infornert_teste/app_todo/core/utils/records_either.dart';
import 'package:infornert_teste/app_todo/data/datasource/i_login_datasource.dart';
import 'package:infornert_teste/app_todo/domain/repositories/i_login_repository.dart';

class LoginRepositoryImp implements ILoginRepository {
  final ILoginDatasource _iLoginDatasource;
  LoginRepositoryImp(this._iLoginDatasource);
  @override
  Future<Result<String>> login({
    required String user,
    required String senha,
  }) async {
    return await _iLoginDatasource.login(user: user, senha: senha);
  }
}
