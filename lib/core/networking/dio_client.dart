import 'package:climeo/core/config/app_config.dart';
import 'package:climeo/core/networking/exceptions.dart';
import 'package:dio/dio.dart';

/// Configured Dio client with base URL, timeouts, and error interceptor.
class DioClient {
  static Dio? _instance;

  Dio _createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.apiBaseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 10),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    // Error interceptor: map DioException to AppException
    dio.interceptors.add(
      InterceptorsWrapper(
        onError: (DioException e, ErrorInterceptorHandler handler) async {
          AppException appException;
          switch (e.type) {
            case DioExceptionType.connectionTimeout:
            case DioExceptionType.sendTimeout:
            case DioExceptionType.receiveTimeout:
              appException = TimeoutException(e.message);
              break;
            case DioExceptionType.connectionError:
              appException = NoInternetException(e.message);
              break;
            case DioExceptionType.badResponse:
              final statusCode = e.response?.statusCode;
              if (statusCode == 404) {
                appException = CityNotFoundException(e.message);
              } else if (statusCode != null && statusCode >= 500) {
                appException = ServerException(e.message);
              } else {
                appException = ServerException(e.message);
              }
              break;
            default:
              appException = ServerException(e.message);
          }
          // Wrap AppException back into a DioException for the handler
          final dioException = DioException(
            requestOptions: e.requestOptions,
            message: appException.message,
            type: DioExceptionType.unknown,
            error: appException,
          );
          return handler.reject(dioException);
        },
      ),
    );

    return dio;
  }

  Dio get instance => _instance ??= _createDio();
}
