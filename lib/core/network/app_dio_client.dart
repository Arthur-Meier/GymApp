import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/core/services/app_logger.dart';

final dioProvider = Provider<Dio>((ref) {
  return AppDioClient(
    logger: ref.watch(appLoggerProvider),
  ).dio;
});

class AppDioClient {
  AppDioClient({
    required AppLogger logger,
    String? token,
  }) : dio = Dio(
          BaseOptions(
            connectTimeout: const Duration(seconds: 15),
            receiveTimeout: const Duration(seconds: 15),
            sendTimeout: const Duration(seconds: 15),
            headers: {
              'accept': 'application/json',
              if (token != null) 'authorization': 'Bearer $token',
            },
          ),
        ) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          logger.info(
            'HTTP ${options.method.toUpperCase()} ${options.uri}',
          );
          handler.next(options);
        },
        onError: (error, handler) {
          logger.error(
            'HTTP failure for ${error.requestOptions.uri}',
            error: error,
            stackTrace: error.stackTrace,
          );
          handler.next(error);
        },
      ),
    );
  }

  final Dio dio;
}
