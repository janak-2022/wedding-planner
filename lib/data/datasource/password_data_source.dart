import 'package:perfect_wedding_planner/index.dart';

abstract interface class PasswordDataSource {
  const PasswordDataSource();

  Future<BaseResponse> forgotPassword(VerificationParams params);

  Future<BaseResponse> resetPassword(VerificationParams params);
}

class PasswordDataSourceImpl implements PasswordDataSource {
  PasswordDataSourceImpl(this._networkInfo, this._retrofitService);

  final NetworkInfo _networkInfo;
  final RetrofitService _retrofitService;

  @override
  Future<BaseResponse> forgotPassword(VerificationParams params) async {
    try {
      final response = await request<BaseResponse>(_networkInfo, () {
        return _retrofitService.forgotPassword(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<BaseResponse> resetPassword(VerificationParams params) async {
    try {
      final response = await request<BaseResponse>(_networkInfo, () {
        return _retrofitService.resetPassword(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}
