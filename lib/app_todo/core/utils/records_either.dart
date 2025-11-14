import 'package:infornert_teste/app_todo/core/utils/error/error_exception.dart';

sealed class Result<T> {}

class Success<T> extends Result<T> {
  final T data;
  Success(this.data);
}

class Failure<T> extends Result<T> {
  final ErrorException error;
  Failure(this.error);
}
