import 'dart:io';

import 'package:dio/dio.dart' as dio;
import 'package:fsit_shop/export.dart';

class DataService {
  final dio.Dio _dio;

  DataService(this._dio);

  Future<DataState<T>> getData<T>({
    required String endPoint,
    Map<String, dynamic>? queryParameters,
    required Function(Map<String, dynamic>) fromJson,
  }) async {
    try {
      final response = await _dio.get(
        DataConsts.baseUrl + endPoint,
        options: dio.Options(headers: headers()),
        queryParameters: queryParameters,
      );
      return handleDataState(response: response, fromJson: fromJson);
    } on dio.DioException catch (error) {
      return handleDataState(response: error.response, fromJson: fromJson);
    }
  }

  Future<DataState<T>> postData<T>({
    dynamic data,
    required String endPoint,
    required Function(Map<String, dynamic>) fromJson,
  }) async {
    try {
      final response = await _dio.post(
        DataConsts.baseUrl + endPoint,
        options: dio.Options(headers: headers()),
        data: data,
      );
      return handleDataState(response: response, fromJson: fromJson);
    } on dio.DioException catch (error) {
      return handleDataState(response: error.response, fromJson: fromJson);
    }
  }

  Future<DataState<T>> postFormData<T>({
    required dio.FormData formData,
    required String endPoint,
    required Function(Map<String, dynamic>) fromJson,
  }) async {
    try {
      final response = await _dio.post(
        DataConsts.baseUrl + endPoint,
        options: dio.Options(headers: headers(isForm: true), contentType: 'multipart/form-data'),
        data: formData,
      );
      return handleDataState(response: response, fromJson: fromJson);
    } on dio.DioException catch (error) {
      return handleDataState(response: error.response, fromJson: fromJson);
    }
  }

  Future<DataState<T>> deleteData<T>({
    dynamic data,
    required String endPoint,
    required Function(Map<String, dynamic>) fromJson,
  }) async {
    try {
      final response = await _dio.delete(
        DataConsts.baseUrl + endPoint,
        options: dio.Options(headers: headers()),
        data: data,
      );
      return handleDataState(response: response, fromJson: fromJson);
    } on dio.DioException catch (error) {
      return handleDataState(response: error.response, fromJson: fromJson);
    }
  }

  Future<DataState<T>> putData<T>({
    dynamic data,
    required String endPoint,
    required Function(Map<String, dynamic>) fromJson,
  }) async {
    try {
      final response = await _dio.put(
        DataConsts.baseUrl + endPoint,
        options: dio.Options(headers: headers()),
        data: data,
      );
      return handleDataState(response: response, fromJson: fromJson);
    } on dio.DioException catch (error) {
      return handleDataState(response: error.response, fromJson: fromJson);
    }
  }

  Future<DataState<T>> handleDataState<T>({
    required dio.Response? response,
    required Function(Map<String, dynamic>) fromJson,
  }) async {
    if (response != null) {
      if (response.statusCode == HttpStatus.ok || response.statusCode == HttpStatus.created) {
        try {
          var result = fromJson(response.data);

          return DataSuccess(result);
        } catch (e) {
          return DataFailed(dio.Response(data: 'unknown error', statusCode: 500, requestOptions: dio.RequestOptions()));
        }
      }
      // else if (response.statusCode == HttpStatus.unauthorized) {
      //   UserService.instance.clearUserData();
      //   Get.offAllNamed(Routes.SPLASH);
      // }
    }

    return DataFailed(
      dio.Response(
        data: response?.data['message'] ?? 'unknown error',
        statusCode: response?.statusCode,
        requestOptions: response?.requestOptions ?? dio.RequestOptions(),
      ),
    );
  }
}