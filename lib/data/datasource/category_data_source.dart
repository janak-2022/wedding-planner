import 'package:perfect_wedding_planner/index.dart';

abstract interface class CategoryDataSource {
  const CategoryDataSource();
  Future<List<Category>> getCategory();
  Future<GenericResponse<Category>> createCategory(Category param);

  Future<GenericResponse<Category>> updateCategory(Category param);

  Future<GenericResponse<Category>> deleteCategory(String param);
}

class CategoryDataSourceImpl implements CategoryDataSource {
  CategoryDataSourceImpl(this._networkInfo, this._retrofitService);

  final NetworkInfo _networkInfo;
  final RetrofitService _retrofitService;

  @override
  Future<List<Category>> getCategory() async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.getCategory(
          PaginationParams(pagination: false),
        );
      });

      return response.data?.docs ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<Category>> createCategory(Category params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.createCategory(params);
      });

      final data = response.data?.copyWith(
        name: params.name,
        icon: params.icon,
      );

      return response.copyWith(data: data);
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<Category>> updateCategory(Category params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.updateCategory(params.id ?? '', params);
      });

      final data = response.data?.copyWith(
        name: params.name,
        icon: params.icon,
      );

      return response.copyWith(data: data);
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<Category>> deleteCategory(String param) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.deleteCategory(param);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}
