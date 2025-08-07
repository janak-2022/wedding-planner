import 'package:perfect_wedding_planner/index.dart';

abstract interface class SettingsDataSource {
  const SettingsDataSource();

  Future<BaseResponse> contactUs(ContactUsParams params);

  Future<BaseResponse> submitFeedback(FeedbackParams params);

  Future<BaseResponse> featureRequest(FeatureParams params);

  Future<List<Faqs>> getFaqs(PaginationParams params);
}

class SettingsDataSourceImpl implements SettingsDataSource {
  SettingsDataSourceImpl(this._networkInfo, this._apis, this._service);

  final NetworkInfo _networkInfo;
  final SettingsService _apis;
  final MasterService _service;

  @override
  Future<BaseResponse> contactUs(ContactUsParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.contactUs(params);
      });

      await requestUploadMultiples(
        _networkInfo,
        _service,
        files: response.data?.images ?? [],
        attachments: params.attachments ?? [],
      );

      await requestUploadMultiples(
        _networkInfo,
        _service,
        files: response.data?.documents ?? [],
        attachments: params.documents ?? [],
      );

      return BaseResponse(status: response.status, message: response.message);
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<BaseResponse> submitFeedback(FeedbackParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.submitFeedback(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<BaseResponse> featureRequest(FeatureParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.featureRequest(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<List<Faqs>> getFaqs(PaginationParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getFaqs(params);
      });

      return response.data?.docs ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}
