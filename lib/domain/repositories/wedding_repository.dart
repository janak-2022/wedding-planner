import 'package:perfect_wedding_planner/index.dart';

abstract interface class WeddingRepository {
  const WeddingRepository();

  ResultFuture<BaseResponse> createWedding(WeddingParams params);

  ResultFuture<List<WeddingUsers>> getWeddingUsers();
}
