import 'dart:io';
import 'package:dio/dio.dart';
import 'package:fms/core/error/socket_error.dart';
import 'package:fms/core/error/timeout_error.dart';
import 'package:fms/core/error/unauthorized_error.dart';
import 'package:fms/core/error/unknown_error.dart';
import 'bad_request_error.dart';
import 'base_error.dart';
import 'cancel_error.dart';
import 'conflict_error.dart';
import 'forbidden_error.dart';
import 'http_error.dart';
import 'internal_server_error.dart';
import 'net_error.dart';
import 'not_found_error.dart';

class Errors {
  static BaseError handleDioError(DioException error) {
    print('DioException Type: ${error.type}');
    print('DioException Message: ${error.message}');
    print('Response data_info_model: ${error.response?.data}');
    print('Status Code: ${error.response?.statusCode}');

    if (error.type == DioExceptionType.unknown) {
      if (error.error is SocketException) return SocketError();
      return NetError();
    } else if (error.type == DioExceptionType.badResponse) {
      switch (error.response?.statusCode) {
        case 400:
          return BadRequestError(message: error.response?.data['message'] ?? 'طلب غير صالح');
        case 401:
          return UnauthorizedError();
        case 403:
          return ForbiddenError();
        case 404:
          return NotFoundError();
        case 409:
          return ConflictError();
        case 500:
          return InternalServerError();
        case 502:
          return HttpError();
        case 503:
          return HttpError();
        default:
          return HttpError();
      }
    } else if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.sendTimeout ||
        error.type == DioExceptionType.receiveTimeout) {
      return TimeoutError();
    } else if (error.type == DioExceptionType.cancel) {
      return CancelError();
    } else {
      return UnknownError();
    }
  }
}