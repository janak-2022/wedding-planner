import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class EventRepositoryImpl implements EventRepository {
  final EventDataSource _dataSource;

  EventRepositoryImpl(this._dataSource);

  @override
  ResultFuture<List<DropDown>> getEvents() async {
    try {
      final result = await _dataSource.getEvents();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}
