import 'package:perfect_wedding_planner/index.dart';

abstract interface class CountdownRepository {
  const CountdownRepository();

  ResultFuture<List<Countdown>> getCountdowns(PaginationParams params);

  ResultFuture<GenericResponse<Countdown>> createCountdown(
    CountdownParams params,
  );

  ResultFuture<GenericResponse<Countdown>> updateCountdown(
    CountdownParams params,
  );

  ResultFuture<BaseResponse> deleteCountdown(String params);

  ResultFuture<GenericResponse<Countdown>> getCountdown(String params);
}
