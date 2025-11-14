import 'package:get/get.dart';
import 'package:infornet_teste/app_todo/data/datasource/i_login_datasource.dart';

class AuthController extends GetxController {
  final ILoginDatasource _iLoginDatasource;

  AuthController(this._iLoginDatasource);

  Future loginAndRefresh() async {
    return await _iLoginDatasource.login(
      user: "testeFlutter",
      senha: "#Qsy&_@73bh",
    );
  }
}
