import 'package:infornert_teste/app_todo/core/services/http_services/http_response_return.dart';

abstract interface class IHttpServices {
  Future<HttpResponseReturn<T>> get<T>({
    required String url,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  });
  Future<HttpResponseReturn<T>> delete<T>({
    required String url,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  });
  Future<HttpResponseReturn<T>> post<T>({
    required String url,
    Object? body,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  });
  Future<HttpResponseReturn<T>> put<T>({
    required String url,
    required dynamic body,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  });
}
