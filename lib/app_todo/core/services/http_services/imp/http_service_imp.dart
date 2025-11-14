import 'package:dio/dio.dart';
import 'package:infornert_teste/app_todo/core/services/http_services/http_response_return.dart';
import 'package:infornert_teste/app_todo/core/services/http_services/i_http_services.dart';
import 'package:infornert_teste/app_todo/core/services/http_services/i_token_provider.dart';

class HttpServiceImp implements IHttpServices {
  final Dio _dio;
  final ITokenProvider tokenProvider;

  HttpServiceImp(this._dio, this.tokenProvider) {
    _dio.options.connectTimeout = const Duration(seconds: 10);
    _dio.options.receiveTimeout = const Duration(seconds: 15);

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await tokenProvider.getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (error, handler) async {
          return handler.next(error);
        },
      ),
    );
  }

  @override
  Future<HttpResponseReturn<T>> get<T>({
    required String url,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.get(
        url,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );

      return HttpResponseReturn<T>(
        data: response.data,
        statusCode: response.statusCode ?? 0,
        headers: response.headers.map,
        success: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        return HttpResponseReturn<T>(
          data: null,
          statusCode: 408,
          message: "Tempo limite excedido",
          success: false,
        );
      }

      return HttpResponseReturn<T>(
        data: null,
        statusCode: e.response?.statusCode ?? 500,
        headers: e.response?.headers.map,
        message: e.response?.data?.toString() ?? e.message,
        success: false,
      );
    } catch (e) {
      return HttpResponseReturn<T>(
        data: null,
        statusCode: 500,
        message: e.toString(),
        success: false,
      );
    }
  }

  @override
  Future<HttpResponseReturn<T>> post<T>({
    required String url,
    Object? body,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.post(
        url,
        data: body,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );

      return HttpResponseReturn<T>(
        data: response.data,
        statusCode: response.statusCode ?? 0,
        headers: response.headers.map,
        success: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        return HttpResponseReturn<T>(
          data: null,
          statusCode: 408,
          message: "Tempo limite excedido",
          success: false,
        );
      }

      return HttpResponseReturn<T>(
        data: null,
        statusCode: e.response?.statusCode ?? 500,
        headers: e.response?.headers.map,
        message: e.response?.data?.toString() ?? e.message,
        success: false,
      );
    } catch (e) {
      return HttpResponseReturn<T>(
        data: null,
        statusCode: 500,
        message: e.toString(),
        success: false,
      );
    }
  }

  @override
  Future<HttpResponseReturn<T>> put<T>({
    required String url,
    required body,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.put(
        url,
        data: body,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );

      return HttpResponseReturn<T>(
        data: response.data,
        statusCode: response.statusCode ?? 0,
        headers: response.headers.map,
        success: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        return HttpResponseReturn<T>(
          data: null,
          statusCode: 408,
          message: "Tempo limite excedido",
          success: false,
        );
      }

      return HttpResponseReturn<T>(
        data: null,
        statusCode: e.response?.statusCode ?? 500,
        headers: e.response?.headers.map,
        message: e.response?.data?.toString() ?? e.message,
        success: false,
      );
    } catch (e) {
      return HttpResponseReturn<T>(
        data: null,
        statusCode: 500,
        message: e.toString(),
        success: false,
      );
    }
  }

  @override
  Future<HttpResponseReturn<T>> delete<T>({
    required String url,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.delete(
        url,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );

      return HttpResponseReturn<T>(
        data: response.data,
        statusCode: response.statusCode ?? 0,
        headers: response.headers.map,
        success: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        return HttpResponseReturn<T>(
          data: null,
          statusCode: 408,
          message: "Tempo limite excedido",
          success: false,
        );
      }

      return HttpResponseReturn<T>(
        data: null,
        statusCode: e.response?.statusCode ?? 500,
        headers: e.response?.headers.map,
        message: e.response?.data?.toString() ?? e.message,
        success: false,
      );
    } catch (e) {
      return HttpResponseReturn<T>(
        data: null,
        statusCode: 500,
        message: e.toString(),
        success: false,
      );
    }
  }
}
