// import 'package:api_test/networking/api_error_model.dart';
// import 'package:api_test/networking/local_status_codes.dart';
import 'package:e_commeric/core/networking/api_error_model.dart';
import 'package:e_commeric/core/networking/local_status_codes.dart';
import 'package:flutter/material.dart';

class ApiErrorFactory {
  static ApiErrorModel get defaultError => ApiErrorModel(
    message: 'somthing went wrong',
    icon: Icons.error,
    statusCode: LocalStatusCodes.defaultError,
  );
}
