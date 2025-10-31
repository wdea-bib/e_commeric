// import 'package:api_test/networking/api_error_factory.dart';
// import 'package:api_test/networking/api_error_model.dart';
// import 'package:api_test/networking/local_status_codes.dart';
// import 'package:api_test/networking/dio_exception_type_extention.dart';
import 'package:dio/dio.dart';
import 'package:e_commeric/core/networking/api_error_factory.dart';
import 'package:e_commeric/core/networking/api_error_model.dart';
import 'package:e_commeric/core/networking/dio_exception_type_extention.dart';
import 'package:e_commeric/core/networking/local_status_codes.dart';
import 'package:flutter/material.dart';

class ApiErrorHandeler {
  static ApiErrorModel handle(dynamic e) {
    if (e is Exception) {
      if (e is DioException) {
        return e.when(
          unknown: () => ApiErrorModel(
            message: "Unexpected error occurred. Please try again later.",
            icon: Icons.error,
            statusCode: LocalStatusCodes.unknownError,
          ),
          cancel: () => ApiErrorModel(
            message: "Request was cancelled.",
            icon: Icons.cancel,
            statusCode: LocalStatusCodes.cancle,
          ),
          connectionTimeout: () => ApiErrorModel(
            message: "Connection timed out. Try again later.",
            icon: Icons.hourglass_empty,
            statusCode: LocalStatusCodes.connectTimeout,
          ),
          receiveTimeout: () => ApiErrorModel(
            message: "Server took too long to respond. Please try again.",
            icon: Icons.timer_off,
            statusCode: LocalStatusCodes.receiveTimeout,
          ),
          sendTimeout: () => ApiErrorModel(
            message: "Request timed out while sending data to the server.",
            icon: Icons.schedule_send,
            statusCode: LocalStatusCodes.sendTimeout,
          ),
          badCertificate: () => ApiErrorModel(
            message: "Invalid SSL certificate. Connection not secure.",
            icon: Icons.lock_outline,
            statusCode: LocalStatusCodes.badCertificate,
          ),
          connectionError: () => ApiErrorModel(
            message: "Connection error. Please check your internet connection.",
            icon: Icons.wifi_off,
            statusCode: LocalStatusCodes.connectionError,
          ),
          badResponse: () => ApiErrorModel(
            message:
                "Server responded with an error (${e.response?.statusCode ?? 'unknown'}).",
            icon: Icons.error_outline,
            statusCode: e.response?.statusCode ?? LocalStatusCodes.badResponse,
          ),
          notImplemented: () => ApiErrorModel(
            message: " error.implemented.",
            icon: Icons.wifi_off,
            statusCode: LocalStatusCodes.noInternetConnection,
          ),
          unknownError: () => ApiErrorModel(
            message: "some thing went wrong internet connection.",
            icon: Icons.wifi_off,
            statusCode: LocalStatusCodes.unknownError,
          ),
        );
      } else {
        // Not a DioException but still an Exception
        return ApiErrorFactory.defaultError;
      }
    }
    return ApiErrorFactory.defaultError;
  }
}
