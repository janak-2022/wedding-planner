import 'package:perfect_wedding_planner/index.dart';

class ContactUsUC extends UseCaseWithParams<BaseResponse, ContactUsParams> {
  const ContactUsUC(this._repository);

  final SettingsRepository _repository;

  @override
  ResultFuture<BaseResponse> call(ContactUsParams params) =>
      _repository.contactUs(params);
}
