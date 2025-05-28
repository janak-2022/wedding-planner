import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class DropdownRepositoryImpl implements DropdownRepository {
  final DropDownDataSource dropDownDataSource;

  DropdownRepositoryImpl(this.dropDownDataSource);

  @override
  ResultFuture<List<Dropdown>> getAccommodations() async {
    try {
      final result = await dropDownDataSource.getAccommodations();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<List<Dropdown>> getEvents() async {
    try {
      final result = await dropDownDataSource.getEvents();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<List<Dropdown>> getMenus() async {
    try {
      final result = await dropDownDataSource.getMenus();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<List<Dropdown>> getRelationships() async {
    try {
      final result = await dropDownDataSource.getRelationships();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<List<Dropdown>> getTables() async {
    try {
      final result = await dropDownDataSource.getTables();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<List<Dropdown>> getTags() async {
    try {
      final result = await dropDownDataSource.getTags();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}
