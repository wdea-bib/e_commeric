import 'package:e_commeric/core/networking/api_error_handeler.dart';
import 'package:e_commeric/core/networking/api_error_model.dart';

class ApiResult<T> {
  ApiResult._();
  factory ApiResult.success(T data) = ApiSuccess<T>;
  factory ApiResult.error(ApiErrorModel error) = ApiError<T>;
  when({
    required Function(T data) onSuccess,
    required Function(ApiErrorModel error) onError,
  }) {
    if (this is ApiSuccess) {
      return onSuccess((this as ApiSuccess).data);
    } else {
      return onError(ApiErrorHandeler.handle((this as ApiError).error));
    }
  }
}

class ApiSuccess<T> extends ApiResult<T> {
  final T data;

  ApiSuccess(this.data) : super._();
}

class ApiError<T> extends ApiResult<T> {
  final ApiErrorModel error;

  ApiError(this.error) : super._();
}
