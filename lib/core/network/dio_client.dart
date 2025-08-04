import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:law_diary/common/constants/api_url.dart';
import 'package:law_diary/core/network/interceptors.dart';
import 'package:law_diary/domain/auth/repositories/auth.dart';
import 'package:law_diary/domain/auth/usecases/token.dart';
import 'package:law_diary/service_locator.dart';

class DioClient {
  late final Dio _dio;

  DioClient()
      : _dio = Dio(
          BaseOptions(
            baseUrl: ApiUrl.baseURL,
            headers: {
              'Content-Type': 'application/json; charset=UTF-8',
            },
            responseType: ResponseType.json,
            sendTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
          ),
        ) {
    _dio.interceptors.addAll([
      LoggerInterceptor(),
      AuthInterceptor(),
    ]);
  }

  Future<Response> get(
    String url, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final Response response = await _dio.get(
        url,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } on DioException {
      rethrow;
    }
  }

  Future<Response> post(
    String url, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final Response response = await _dio.post(
        url,
        data: data,
        options: options,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> put(
    String url, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final Response response = await _dio.patch(
        url,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> delete(
    String url, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final Response response = await _dio.delete(
        url,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return response.data;
    } catch (e) {
      rethrow;
    }
  }
}

// class AuthInterceptor extends Interceptor {
//   @override
//   void onRequest(
//       RequestOptions options, RequestInterceptorHandler handler) async {
//     try {
//       final String token = await sl<TokenUseCase>().call();
//       options.headers['Authorization'] = 'Bearer $token';
//     } catch (e) {
//       debugPrint('Error fetching token: $e');
//     }
//     return handler.next(options);
//   }

//   @override
//   void onError(DioException err, ErrorInterceptorHandler handler) async {
//     print(">>>> error >>>>> statuscode ${err.response?.statusCode}");
//     print(">>>> error >>>>> message ${err.response?.data['message']}");
//     if (err.response?.statusCode == 500 && err.response?.data['message'] == 'jwt expired') {
//       print(">>>>> True");
//       final isRefresh = await sl<AuthRepository>().refreshToken();
//       print(">>> refresh $isRefresh");
//     }
//   }
// }
class AuthInterceptor extends Interceptor {
  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    try {
      final String token = await sl<TokenUseCase>().call();
      options.headers['Authorization'] = 'Bearer $token';
    } catch (e) {
      debugPrint('Error fetching token: $e');
    }
    return handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final requestOptions = err.requestOptions;

    final isTokenExpired = err.response?.statusCode == 500 &&
        err.response?.data['message'] == 'jwt expired';

    if (isTokenExpired) {
      debugPrint("Token expired. Trying to refresh...");

      try {
        final success = await sl<AuthRepository>().refreshToken();

        if (success) {
          // Get the new token
          final String newToken = await sl<TokenUseCase>().call();

          // Clone the original request
          final newOptions = Options(
            method: requestOptions.method,
            headers: Map<String, dynamic>.from(requestOptions.headers)
              ..['Authorization'] = 'Bearer $newToken',
          );

          newOptions.headers!['Authorization'] = 'Bearer $newToken';

          final dio = Dio(); // New Dio instance or use a shared one
          dio.options = requestOptions.extra['dio_options'] ?? Dio().options;

          final response = await dio.request(
            err.requestOptions.uri.toString(),
            data: requestOptions.data,
            queryParameters: requestOptions.queryParameters,
            options: newOptions,
          );

          return handler.resolve(response); // Return the new response
        } else {
          debugPrint("Token refresh failed.");
        }
      } catch (e) {
        debugPrint("Token refresh exception: $e");
      }
    }

    return handler.next(err); // Continue with the error if retry fails
  }
}
