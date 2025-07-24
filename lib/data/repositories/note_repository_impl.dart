import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class NoteRepositoryImpl implements NoteRepository {
  final NoteDataSource _dataSource;

  NoteRepositoryImpl(this._dataSource);

  @override
  ResultFuture<GenericResponse<List<Note>>> getNotes(
    PaginationParams params,
  ) async {
    try {
      final result = await _dataSource.getNotes(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<Note>> saveNote(Note params) async {
    try {
      final result = await _dataSource.saveNote(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> deleteNote(String params) async {
    try {
      final result = await _dataSource.deleteNote(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}
