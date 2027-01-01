import 'package:dio/dio.dart';

class ApiExceptions implements Exception {
  final String detail;
  final int? statusCode;

  const ApiExceptions({required this.detail, this.statusCode});

  factory ApiExceptions.handleError(DioException error) {
    final data = error.response?.data;

    String message = 'Something went wrong.';

    if (data is Map) {
      message =
          data['message']?.toString() ??
          data['detail']?.toString() ??
          data['error']?.toString() ??
          message;
    }

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        message = 'Connection timeout. Please try again.';
        break;

      case DioExceptionType.connectionError:
        message = 'No internet connection.';
        break;

      case DioExceptionType.cancel:
        message = 'Request was cancelled.';
        break;

      default:
        break;
    }

    return ApiExceptions(
      detail: message,
      statusCode: error.response?.statusCode,
    );
  }

  @override
  String toString() => detail;
}
