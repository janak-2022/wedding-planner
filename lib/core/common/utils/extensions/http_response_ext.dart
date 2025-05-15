import 'package:retrofit/retrofit.dart';

extension HttpResponseExt on HttpResponse<dynamic> {
  bool get isSuccessful {
    final statusCode = response.statusCode ?? 0;
    return statusCode >= 200 && statusCode < 300;
  }
}
