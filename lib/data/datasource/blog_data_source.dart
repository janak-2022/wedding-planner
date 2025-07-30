import 'dart:async';

import 'package:perfect_wedding_planner/index.dart';

abstract interface class BlogDataSource {
  const BlogDataSource();

  Future<List<Blog>> getBlogs(PaginationParams params);

  Future<Blog> getBlog(String params);

  Future<List<Blog>> getTips(PaginationParams params);

  Future<Blog> getTipsDetails(String params);

  Future<Blog> favourite(Blog params);
}

class BlogDataSourceImpl implements BlogDataSource {
  BlogDataSourceImpl(this._networkInfo, this._apis);

  final NetworkInfo _networkInfo;
  final BlogService _apis;

  @override
  Future<List<Blog>> getBlogs(PaginationParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getBlogs(params.page, params.limit, params);
      });

      return response.data?.docs ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<Blog> getBlog(String params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getBlog(params);
      });

      if (response.data != null) {
        return response.data!;
      }

      throw ApiException(
        message: response.message,
        statusCode: response.status,
      );
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<List<Blog>> getTips(PaginationParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getTips();
      });

      return response.data?.docs ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<Blog> getTipsDetails(String params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getTipsDetails(params);
      });

      if (response.data != null) {
        return response.data!;
      }

      throw ApiException(
        message: response.message,
        statusCode: response.status,
      );
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<Blog> favourite(Blog params) async {
    try {
      await request(_networkInfo, () {
        return _apis.favourite(params.id);
      });

      return params.copyWith(favourite: !params.favourite);
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}
