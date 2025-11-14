import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:infornert_teste/app_todo/core/services/http_services/i_http_services.dart';
import 'package:infornert_teste/app_todo/core/services/http_services/i_token_provider.dart';
import 'package:infornert_teste/app_todo/core/services/http_services/imp/http_service_imp.dart';
import 'package:infornert_teste/app_todo/core/services/http_services/imp/token_provider_imp.dart';
import 'package:infornert_teste/app_todo/core/services/storage_service/i_storage_service.dart';
import 'package:infornert_teste/app_todo/core/services/storage_service/imp/storage_service_imp.dart';
import 'package:infornert_teste/app_todo/data/datasource/i_get_all_todo_datasource.dart';
import 'package:infornert_teste/app_todo/data/datasource/i_login_datasource.dart';
import 'package:infornert_teste/app_todo/data/datasource/remote/implementations/get_all_todo_datasource_imp.dart';
import 'package:infornert_teste/app_todo/data/datasource/remote/implementations/login_datasource_imp.dart';
import 'package:infornert_teste/app_todo/data/repositories/implementations/get_all_todos_repository_imp.dart';
import 'package:infornert_teste/app_todo/data/repositories/implementations/login_repository_imp.dart';
import 'package:infornert_teste/app_todo/domain/repositories/i_get_all_todo_repository.dart';
import 'package:infornert_teste/app_todo/domain/repositories/i_login_repository.dart';
import 'package:infornert_teste/app_todo/domain/usecases/i_get_all_todo_usecases.dart';
import 'package:infornert_teste/app_todo/domain/usecases/i_login_usecase.dart';
import 'package:infornert_teste/app_todo/domain/usecases/implementations/get_all_todo_usecases_imp.dart';
import 'package:infornert_teste/app_todo/domain/usecases/implementations/login_usecase_imp.dart';
import 'package:infornert_teste/app_todo/presentation/lista_todo_view/controllers/auth_controller.dart';
import 'package:infornert_teste/app_todo/presentation/lista_todo_view/controllers/lista_controller.dart';

class InjectorDi {
  static Future init() async {
    // others
    Get.lazyPut<Dio>(() => Dio());
    Get.lazyPut<IStorageService>(() => StorageServiceSharedPrefs());
    Get.lazyPut<ITokenProvider>(() => TokenProviderImp());
    Get.lazyPut<IHttpServices>(() => HttpServiceImp(Get.find(), Get.find()));

    //datasource
    Get.lazyPut<IGetAllTodoDatasource>(
      () => GetAllTodoDatasourceImp(Get.find()),
    );
    Get.lazyPut<ILoginDatasource>(
      () => LoginDatasourceImp(Get.find(), Get.find()),
    );

    // repository
    Get.lazyPut<IGetAllNotesRepository>(
      () => GetAllTodosRepositoryImp(Get.find()),
    );
    Get.lazyPut<ILoginRepository>(() => LoginRepositoryImp(Get.find()));
    // usecases
    Get.lazyPut<IGetAllNotesUsecases>(() => GetAllTodoUsecasesImp(Get.find()));
    Get.lazyPut<ILoginUsecase>(() => LoginUsecaseImp(Get.find()));

    // controllers

    Get.lazyPut<ListaController>(() => ListaController(Get.find(), Get.find()));
    Get.lazyPut<AuthController>(() => AuthController(Get.find()));
  }
}
