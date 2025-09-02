import 'package:perfect_wedding_planner/index.dart';

abstract interface class SettingsRepository {
  const SettingsRepository();

  ResultFuture<BaseResponse> contactUs(ContactUsParams params);

  ResultFuture<List<Ticket>> getTickets();

  ResultFuture<BaseResponse> submitFeedback(FeedbackParams params);

  ResultFuture<BaseResponse> featureRequest(FeatureParams params);

  ResultFuture<List<FaqsCategory>> getFaqs();
}
