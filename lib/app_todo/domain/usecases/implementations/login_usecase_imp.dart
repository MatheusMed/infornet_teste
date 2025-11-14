import 'package:infornert_teste/app_todo/core/utils/records_either.dart';
import 'package:infornert_teste/app_todo/domain/repositories/i_login_repository.dart';
import 'package:infornert_teste/app_todo/domain/usecases/i_login_usecase.dart';

class LoginUsecaseImp implements ILoginUsecase {
  final ILoginRepository _iLoginRepository;
  LoginUsecaseImp(this._iLoginRepository);
  @override
  Future<Result<String>> login({
    required String user,
    required String senha,
  }) async {
    return await _iLoginRepository.login(user: user, senha: senha);
  }
}
