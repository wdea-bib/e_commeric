import 'package:dio/dio.dart';
import 'package:e_commeric/core/networking/api_error_model.dart';

extension DioExceptionTypeExtention on DioException {
  ApiErrorModel when({
    required ApiErrorModel Function() unknown,
    required ApiErrorModel Function() cancel,
    required ApiErrorModel Function() connectionTimeout,
    required ApiErrorModel Function() receiveTimeout,
    required ApiErrorModel Function() sendTimeout,
    required ApiErrorModel Function() badCertificate,
    required ApiErrorModel Function() notImplemented,
    required ApiErrorModel Function() connectionError,
    required ApiErrorModel Function() badResponse,
    required ApiErrorModel Function() unknownError,
  }) {
    if (type == DioExceptionType.badResponse) {
      return badResponse();
    } else if (type == DioExceptionType.cancel) {
      return cancel();
    } else if (type == DioExceptionType.connectionTimeout) {
      return connectionTimeout();
    } else if (type == DioExceptionType.receiveTimeout) {
      return receiveTimeout();
    } else if (type == DioExceptionType.sendTimeout) {
      return sendTimeout();
    } else if (type == DioExceptionType.badCertificate) {
      return badCertificate();
    } else if (type == DioExceptionType.connectionError) {
      return connectionError();
    } else {
      return unknown();
    }
  }
}
