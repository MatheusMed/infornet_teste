import 'package:infornert_teste/app_todo/core/utils/records_either.dart';

abstract interface class ILoginDatasource {
  Future<Result<String>> login({required String user, required String senha});
}
