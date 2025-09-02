import 'package:perfect_wedding_planner/index.dart';

abstract interface class SettingsDataSource {
  const SettingsDataSource();

  Future<BaseResponse> contactUs(ContactUsParams params);

  Future<List<Ticket>> getTickets();

  Future<BaseResponse> submitFeedback(FeedbackParams params);

  Future<BaseResponse> featureRequest(FeatureParams params);

  Future<List<FaqsCategory>> getFaqs();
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
  Future<List<Ticket>> getTickets() async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getTickets(PaginationParams(pagination: false));
      });

      return response.data?.docs ?? [];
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
  Future<List<FaqsCategory>> getFaqs() async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getFaqs();
      });

      return response.data ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}
