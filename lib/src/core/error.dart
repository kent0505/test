import 'package:dio/dio.dart';

import 'package:flutter/widgets.dart';

import 'constants.dart';

enum MyError {
  none,
  unknown,

  timeout,
  server,
  noInternet;

  String getErrorMessage(BuildContext context) {
    final l = context.l10n;

    return switch (this) {
      MyError.none => '',
      MyError.unknown => l.settings, // change
      MyError.timeout => 'Request timeout. Please try again.',
      MyError.server => 'Server error. Try later.',
      MyError.noInternet => 'No internet connection',
    };
  }
}

final class ApiException implements Exception {
  ApiException({required this.error});

  final MyError error;

  factory ApiException.fromDio(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return ApiException(error: MyError.timeout);
      case DioExceptionType.connectionError:
        return ApiException(error: MyError.noInternet);
      default:
        return ApiException(error: MyError.server);
    }
  }
}
