import 'package:perfect_wedding_planner/index.dart';

abstract interface class AttachmentDataSource {
  const AttachmentDataSource();

  Future<BaseResponse> deleteAttachment(String params);
}

class AttachmentDataSourceImpl implements AttachmentDataSource {
  AttachmentDataSourceImpl(this._networkInfo, this._retrofitService);

  final NetworkInfo _networkInfo;
  final RetrofitService _retrofitService;

  @override
  Future<BaseResponse> deleteAttachment(String params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.deleteAttachment(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}
