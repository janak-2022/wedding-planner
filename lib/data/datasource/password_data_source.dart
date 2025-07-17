import 'package:perfect_wedding_planner/index.dart';

abstract interface class PasswordDataSource {
  const PasswordDataSource();

  Future<BaseResponse> forgotPassword(VerificationParams params);

  Future<BaseResponse> resetPassword(VerificationParams params);

  Future<BaseResponse> changePassword(PasswordParams params);
}

class PasswordDataSourceImpl implements PasswordDataSource {
  PasswordDataSourceImpl(this._networkInfo, this._apis);

  final NetworkInfo _networkInfo;
  final AuthService _apis;

  @override
  Future<BaseResponse> forgotPassword(VerificationParams params) async {
    try {
      final response = await request<BaseResponse>(_networkInfo, () {
        return _apis.forgotPassword(params);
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
        return _apis.resetPassword(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<BaseResponse> changePassword(PasswordParams params) async {
    try {
      final response = await request<BaseResponse>(
        _networkInfo,
        () => _apis.changePassword(params),
      );

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}
