import 'package:collection/collection.dart';
import 'package:perfect_wedding_planner/index.dart';

abstract interface class GuestDataSource {
  const GuestDataSource();

  Future<GenericResponse<String>> createGuest(GuestParams params);
}

class GuestDataSourceImpl implements GuestDataSource {
  GuestDataSourceImpl(
    this._networkInfo,
    this._preference,
    this._retrofitService,
  );

  final NetworkInfo _networkInfo;
  final PreferenceManager _preference;
  final RetrofitService _retrofitService;

  @override
  Future<GenericResponse<String>> createGuest(GuestParams params) async {
    try {
      final wId = (await _preference.getWedding())?.id;

      final response = await request(_networkInfo, () {
        return _retrofitService.createGuest(wId ?? '', params);
      });

      final items = response.data?.details ?? [];

      if (items.isNotEmpty) {
        await Future.wait(
          items.mapIndexed((index, item) {
            return requestUpload(
              _networkInfo,
              _retrofitService,
              endpoint: item.data.url,
              filePath: params.attachments?[index] ?? '',
              fields: item.data.fields,
            );
          }).toList(),
          eagerError: true,
        );
        return GenericResponse.success(
          message: response.message,
          data: response.data?.id,
        );
      }
      return GenericResponse.success(
        message: response.message,
        data: response.data?.id,
      );
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}
