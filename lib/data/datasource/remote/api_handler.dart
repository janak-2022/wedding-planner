import 'dart:io';

import 'package:dio/dio.dart';
import 'package:mime/mime.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:retrofit/dio.dart';

Future<T> request<T>(
  NetworkInfo networkInfo,
  Future<HttpResponse<T>> Function() call,
) async {
  try {
    if (!await networkInfo.isConnected()) {
      throw const NetworkException();
    }

    final response = await call();

    if (response.isSuccessful) {
      return response.data;
    }

    throw ApiException(
      message: response.response.statusMessage ?? '',
      statusCode: response.response.statusCode ?? 0,
    );
  } on DioException catch (e, st) {
    LoggerHelper.getLogger(WeddingPlannerApp).severe('DioException', e, st);
    throw ApiException.fromDioError(e);
  } on ApiException catch (e, st) {
    LoggerHelper.getLogger(WeddingPlannerApp).severe('ApiException', e, st);
    rethrow;
  } catch (e, st) {
    LoggerHelper.getLogger(WeddingPlannerApp).severe('Catch', e, st);
    throw ApiException(
      statusCode: -6,
      message: 'An unexpected error occurred: ${e.toString()}',
    );
  }
}

Future<void> requestUpload(
  NetworkInfo networkInfo,
  RetrofitService retrofit, {
  required String endpoint,
  required String filePath,
  required Map<String, dynamic> fields,
}) async {
  try {
    if (!await networkInfo.isConnected()) {
      throw const NetworkException();
    }

    final params = FormData.fromMap({
      'file': await MultipartFile.fromFile(
        filePath,
        filename: filePath.split(Platform.pathSeparator).last,
      ),
      Headers.contentTypeHeader: lookupMimeType(filePath) ?? '',
      ...fields.map((key, value) => MapEntry(key, value as String)),
    });

    final response = await retrofit.fileUpload(endpoint, params);

    if (response.isSuccessful) {
      return;
    }

    throw ApiException(
      message: response.response.statusMessage ?? '',
      statusCode: response.response.statusCode ?? 0,
    );
  } on DioException catch (e, st) {
    LoggerHelper.getLogger(WeddingPlannerApp).severe('DioException', e, st);
    throw ApiException.fromDioError(e);
  } on ApiException catch (e, st) {
    LoggerHelper.getLogger(WeddingPlannerApp).severe('ApiException', e, st);
    rethrow;
  } catch (e, st) {
    LoggerHelper.getLogger(WeddingPlannerApp).severe('Catch', e, st);
    throw ApiException(
      statusCode: -6,
      message: 'An unexpected error occurred: ${e.toString()}',
    );
  }
}
