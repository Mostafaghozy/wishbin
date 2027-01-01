import 'package:dio/dio.dart';
import '../storage/token_storage.dart';

class ApiInterceptors extends Interceptor {
  final TokenStorage tokenStorage;

  ApiInterceptors(this.tokenStorage);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final token = await tokenStorage.getToken();

      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }

      handler.next(options);
    } catch (e) {
      handler.reject(DioException(requestOptions: options, error: e));
    }
  }
}
