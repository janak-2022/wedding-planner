import 'package:dio/dio.dart' hide Headers;
import 'package:perfect_wedding_planner/index.dart';
import 'package:retrofit/retrofit.dart';

part 'subscription_service.g.dart';

@RestApi()
abstract class SubscriptionService {
  factory SubscriptionService(Dio dio, {required String baseUrl}) =
      _SubscriptionService;

  @POST(epSubscription)
  Future<HttpResponse<GenericResponse<PaginationData<Subscriptions>>>>
  getSubscriptions();
}
