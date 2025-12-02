import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:playground_booking_app/global/dio/exceptions.dart';
import 'package:playground_booking_app/global/utils/logger.dart';

class AppInterceptor extends Interceptor {
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // TODO 
    // final userRepo = get<UserRepo>();
    // options.headers['Accept'] = 'application/json';
    // if (userRepo.isSignedIn) {
    //   options.headers['Authorization'] = 'Bearer ${userRepo.user?.token}';
    //   debugPrint('Bearer ${userRepo.user?.token}');
    // }
    return handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    logger.f(
      'Message: ${err.message}\n'
      'Error${err.error}\n'
      'Status code: ${err.response?.statusCode}\n'
      'Type: ${err.type}\n'
      'Response: ${err.response?.data}',
    );
    if (err.response?.statusCode == 401 || err.response?.statusCode == 403) {
      // TODO
      //get<AuthManagerBloc>().add(SignOutRequested());
      throw UnauthorizedException(err.requestOptions);
    }
    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout) {
      throw DeadlineExceededException(err.requestOptions);
    }
    throw CustomDioException(
      response: err.response,
      requestOptions: err.requestOptions,
    );
  }
}
