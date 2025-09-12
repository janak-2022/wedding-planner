import 'package:perfect_wedding_planner/index.dart';

abstract interface class WeddingRepository {
  const WeddingRepository();

  ResultFuture<List<WeddingQuestion>> getWeddingQuestions();

  ResultFuture<BaseResponse> createWedding(WeddingParams params);

  ResultFuture<BaseResponse> updateWedding(WeddingParams params);

  ResultFuture<List<WeddingUsers>> getWeddingUsers();
}
