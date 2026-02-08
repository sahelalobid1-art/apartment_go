import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'api_consumer.dart';
import 'end_points.dart';
import 'token_storage.dart';
import 'package:apartment_go/core/errors/exceptions.dart';

class DioConsumer implements ApiConsumer {
  final Dio client;

  DioConsumer({required this.client}) {
    (client.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      final client = HttpClient();
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      return client;
    };

    client.options
      ..baseUrl = EndPoints.baseUrl
      ..responseType = ResponseType.json
      ..followRedirects = false
      ..validateStatus = (status) => status! < 500;

    client.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          options.headers[EndPoints.accept] = EndPoints.applicationJson;

          // إضافة توكن JWT من TokenStorage
          final token = await TokenStorage.getToken();
          if (token != null && token.isNotEmpty) {
            options.headers[EndPoints.authorization] = "${EndPoints.bearer} $token";
          }

          if (kDebugMode) {
            print("TOKEN => $token");
            print('REQUEST[${options.method}] => PATH: ${options.path}');
          }

          return handler.next(options);
        },
        onResponse: (response, handler) {
          if (kDebugMode) {
            print('RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}');
          }
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          if (kDebugMode) {
            print('ERROR[${e.response?.statusCode}] => PATH: ${e.requestOptions.path}');
          }
          return handler.next(e);
        },
      ),
    );

    if (kDebugMode) {
      client.interceptors.add(LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
        responseBody: true,
        error: true,
      ));
    }
  }

  @override
  Future<dynamic> get(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await client.get(path, queryParameters: queryParameters);
      return response.data;
    } on DioException catch (e) {
      handleDioException(e);
    }
  }

  @override
  Future<dynamic> post(String path,
      {dynamic body, Map<String, dynamic>? queryParameters, bool isFormData = false}) async {
    try {
      final response = await client.post(
        path,
        data: isFormData && body is Map<String, dynamic> ? FormData.fromMap(body) : body,
        queryParameters: queryParameters,
      );
      return response.data;
    } on DioException catch (e) {
      handleDioException(e);
    }
  }

  @override
  Future<dynamic> put(String path,
      {dynamic body, Map<String, dynamic>? queryParameters, bool isFormData = false}) async {
    try {
      final response = await client.put(
        path,
        data: isFormData && body is Map<String, dynamic> ? FormData.fromMap(body) : body,
        queryParameters: queryParameters,
      );
      return response.data;
    } on DioException catch (e) {
      handleDioException(e);
    }
  }

  @override
  Future<dynamic> delete(String path,
      {Map<String, dynamic>? body, Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await client.delete(path, data: body, queryParameters: queryParameters);
      return response.data;
    } on DioException catch (e) {
      handleDioException(e);
    }
  }
}
